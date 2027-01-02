// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class FluxerLocalizationsBg extends FluxerLocalizations {
  FluxerLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get reconnectingTitle => 'Сбъркахме!';

  @override
  String get chatJumpToPresent => 'Към най-новите';

  @override
  String get chatViewingOlderMessages => 'Преглеждаш по-стари съобщения';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Към първото непрочетено съобщение';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Маркирай като прочетено';

  @override
  String get chatNewMessagesBarMarkRead => 'Маркирай като прочетено';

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

    return '$unreadCountString+ нови съобщения от $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount нови съобщения',
      one: '$unreadCount ново съобщение',
    );
    return '$_temp0 от $compactTime';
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

    return '$unreadCountString+ нови от $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount нови',
      one: '$unreadCount ново',
    );
    return '$_temp0 от $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Нещо не е наред с инстанцията.\nТрябва да се оправи за секунда!';

  @override
  String get gatewayReconnectingToast => 'Свързване отново…';

  @override
  String get gatewayReconnectTryAgain => 'Опитай отново';

  @override
  String get gatewayConnectedToast => 'Свързан';

  @override
  String gatewayOfflineToast(String productName) {
    return 'You\'re offline. $productName reconnects when you\'re back online.';
  }

  @override
  String get sessionExpiredToast =>
      'Вашата сесия е изтекла. Моля, влезте отново.';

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
    return 'Акаунтът ти ще бъде изтрит на $date. Ако влезеш преди това, изтриването се отменя.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Акаунтът ти е насрочен за изтриване. Ако влезеш преди датата на изтриване, то се отменя.';

  @override
  String get accountDeletionImmediateNotice =>
      'Изтриваме акаунта ти сега. Ако акаунтът ти има имейл адрес, ще ти изпратим имейл, когато приключим.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Изтриваме акаунта ти сега.';

  @override
  String get accountDisabledNotice =>
      'Акаунтът ти е деактивиран. Влез отново, когато искаш да го използваш.';

  @override
  String splashStartupFailed(String error) {
    return 'Неуспешно стартиране: $error';
  }

  @override
  String get retry => 'Опитай отново';

  @override
  String get splashConnectionLost => 'Връзката е изгубена';

  @override
  String get splashViewOnStatusPage => 'Преглед на страницата за състоянието';

  @override
  String get splashConnectionIssuesPrompt => 'Проблеми с връзката?';

  @override
  String get splashStatusPageLink => 'Страница със състоянието';

  @override
  String get splashReadIncident => 'Прочети инцидента';

  @override
  String get splashIncidentHistory => 'История на инцидентите';

  @override
  String get nagbarLearnMore => 'Научи повече';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Планирана е поддръжка за $localizedTime. Очаквана продължителност: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Извършва се поддръжка. Очаквана продължителност: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Поддръжката приключи.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Здравей, $displayName, заяви акаунта си, за да не загубиш достъп.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Здравей, $displayName, потвърди имейл адреса си.';
  }

  @override
  String get verificationResendEmail => 'Изпрати имейла отново';

  @override
  String get verificationEmailSent =>
      'Изпратен е имейл за потвърждение. Провери входящата си поща.';

  @override
  String get verificationEmailRateLimited =>
      'Поиска твърде много имейли за потвърждение. Изчакай малко и опитай отново.';

  @override
  String get nagbarOpenSettings => 'Отваряне на настройките';

  @override
  String get systemPermissionSettingsTitle => 'Разреши разрешение';

  @override
  String get systemPermissionSettingsOpenSettings => 'Отваряне на настройките';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName няма достъп до микрофона ви. Можете да го активирате в настройките за поверителност на устройството си.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName няма достъп до камерата ви. Можете да я активирате в настройките за поверителност на устройството си.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName няма достъп до вашата библиотека със снимки. Можете да я активирате в настройките за поверителност на устройството си.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName няма разрешение за изпращане на известия. Можете да го активирате в настройките на устройството си.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Абонаментът ви не беше подновен, но все още имате достъп до предимствата на $productName до $graceDate. Предприемете действия сега, за да не загубите всички предимства.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Абонаментът ти за $productName не успя да се поднови. Запазваш предимствата на $productName до $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Вашият абонамент за $productName е изтекъл. Подновете сега, за да запазите предимствата си.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Абонаментът ти за $productName изтече.';
  }

  @override
  String get nagbarManageSubscription => 'Управление на абонамента';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Добре дошли в $productFullName. Разгледайте предимствата на $productName и управлявайте абонамента си.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Вижте функциите на $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Имате нов код за подарък, който чака в инвентара ви с подаръци.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Имате $count нови кода за подаръци, които чакат в инвентара ви с подаръци.';
  }

  @override
  String get nagbarViewGiftInventory => 'Преглед на инвентара с подаръци';

  @override
  String get nagbarVisionaryMfa =>
      'Активирайте двуфакторна автентикация, за да защитите своя Visionary акаунт.';

  @override
  String get nagbarEnableMfa => 'Активирай 2FA';

  @override
  String nagbarGuildMembershipCta(String communityName) {
    return 'Присъедини се към $communityName, за да разговаряш с екипа и да си в крак с новостите.';
  }

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String nagbarJoinCommunity(String communityName) {
    return 'Присъединяване към $communityName';
  }

  @override
  String get nagbarPushNotification =>
      'Разрешете известията, за да не пропускате съобщения и споменавания.';

  @override
  String get nagbarEnableNotifications => 'Включване на известията';

  @override
  String get email => 'Имейл';

  @override
  String get emailInvalid => 'Моля, въведете валиден имейл адрес.';

  @override
  String get password => 'Парола';

  @override
  String get forgotPassword => 'Забравена парола?';

  @override
  String get logIn => 'Вход';

  @override
  String get logInWithPasskey => 'Влезте с пропуск';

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
          'С влизането приемаш <terms>Условията за ползване</terms> и <privacy>Политиката за поверителност</privacy>.',
      'terms': 'С влизането приемаш <terms>Условията за ползване</terms>.',
      'other':
          'С влизането приемаш <privacy>Политиката за поверителност</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'Продължи с $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Влез с доставчика на единен вход (SSO) на организацията ти.';

  @override
  String get failedToStartSso => 'Неуспешно стартиране на SSO';

  @override
  String get ssoCancelled => 'Влизането чрез SSO беше отменено';

  @override
  String preferSso(String provider) {
    return 'Предпочитате ли да използвате SSO? Продължете с $provider.';
  }

  @override
  String get needAccountPrompt => 'Нямаш акаунт? ';

  @override
  String get register => 'Регистрация';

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
  String get orDivider => 'ИЛИ';

  @override
  String get cancel => 'Отказ';

  @override
  String get ipAuthCheckEmail => 'Провери имейла си';

  @override
  String ipAuthDescription(String email) {
    return 'Изпратихме имейл с връзка за оторизиране на този вход. Моля, отворете входящата си поща на адрес $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Връзката е изгубена';

  @override
  String get ipAuthConnectionLostDescription =>
      'Изгубихме връзката, докато чакахме оторизация. Моля, опитайте отново.';

  @override
  String get ipAuthLinkExpired => 'Връзката за влизане е изтекла';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Тази връзка за оторизация е изтекла. Моля, влезте отново.';

  @override
  String get ipAuthResendEmail => 'Изпрати имейла отново';

  @override
  String get ipAuthResent => 'Изпратено отново';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds сек.';
  }

  @override
  String get back => 'Назад';

  @override
  String get next => 'Напред';

  @override
  String get create => 'Създаване';

  @override
  String get mfaTitle => 'Двуфакторно удостоверяване';

  @override
  String get mfaChooseMethod => 'Изберете метод за проверка';

  @override
  String get mfaMethodTotp => 'Приложение за удостоверяване';

  @override
  String get mfaMethodWebauthn => 'Защитен ключ / ключ за достъп';

  @override
  String get mfaTotpDescription =>
      'Въведете 6-цифрения код от приложението си за удостоверяване или един от резервните си кодове.';

  @override
  String get mfaCodeLabel => 'Код';

  @override
  String get mfaTryAnotherMethod => 'Опитай друг метод';

  @override
  String get mfaPasskeyUnavailable =>
      'Ключовете за достъп от тази инстанция не работят в това приложение, а акаунтът ти няма друг метод за потвърждение. Влез през уеб версията.';

  @override
  String get mfaUseSecurityKey =>
      'Опитай със защитен ключ / ключ за достъп вместо това';

  @override
  String get mfaUseBackupCode => 'Използвай резервен код';

  @override
  String get mfaUseAuthenticatorCode =>
      'Използвай код от приложението за удостоверяване';

  @override
  String get accountSelectorTitle => 'Избери акаунт';

  @override
  String get accountSelectorDescription =>
      'Избери акаунт, за да продължиш, или добави друг.';

  @override
  String get accountAdd => 'Добавяне на акаунт';

  @override
  String get accountRemoveDescription =>
      'Това ще премахне запазената сесия за този акаунт.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Да излезеш ли от $identifier?';
  }

  @override
  String get accountExpired => 'Изтекло';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Сесията ви за $name изтече. Влезте отново.';
  }

  @override
  String get accountManageTitle => 'Управление на акаунтите';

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
      'Неуспешно превключване на акаунти. Опитай отново.';

  @override
  String get profileTabMenuSwitchAccounts => 'Смяна на акаунт';

  @override
  String get statusChangeSheetTitle => 'Задаване на статус';

  @override
  String get statusOnlineStatusSection => 'Онлайн статус';

  @override
  String get statusOnline => 'Онлайн';

  @override
  String get statusIdle => 'Неактивен';

  @override
  String get statusDnd => 'Не ме безпокойте';

  @override
  String get statusInvisible => 'Невидим';

  @override
  String get statusOffline => 'Офлайн';

  @override
  String get statusUntilIChangeIt => 'Докато не го променя';

  @override
  String get statusDontClear => 'Без изчистване';

  @override
  String get statusFor10Seconds => 'За 10 секунди';

  @override
  String get statusClearAfter10Seconds => '10 секунди';

  @override
  String get statusClearAfter15Minutes => '15 минути';

  @override
  String get statusClearAfter30Minutes => '30 минути';

  @override
  String get statusClearAfter1Hour => '1 час';

  @override
  String get statusClearAfter3Hours => '3 часа';

  @override
  String get statusClearAfter4Hours => '4 часа';

  @override
  String get statusClearAfter8Hours => '8 часа';

  @override
  String get statusClearAfter24Hours => '24 часа';

  @override
  String get statusClearAfter3Days => '3 дни';

  @override
  String get statusDndDescription => 'Няма да получаваш известия на компютъра';

  @override
  String get statusInvisibleDescription => 'Ще изглеждаш офлайн';

  @override
  String get customStatusSetTitle => 'Задаване на персонализиран статус';

  @override
  String get customStatusCurrentHint => 'Персонализиран статус';

  @override
  String get customStatusClear => 'Изчистване на персонализиран статус';

  @override
  String get customStatusPlaceholder => 'Какво става?';

  @override
  String get customStatusChooseEmoji => 'Избери емоджи';

  @override
  String get customStatusClearAfter => 'Изчистване след';

  @override
  String get customStatusSave => 'Запазване';

  @override
  String get accountActive => 'Активен акаунт';

  @override
  String get signOut => 'Изход';

  @override
  String get suspendedTemporaryTitle => 'Акаунтът е временно блокиран';

  @override
  String get suspendedBannedTitle => 'Акаунтът е блокиран';

  @override
  String get suspendedClosedTitle => 'Акаунтът е закрит';

  @override
  String get suspendedWhatHappened => 'Какво се случи';

  @override
  String get suspendedWhy => 'Защо';

  @override
  String get suspendedHowWeDecided => 'Как решихме';

  @override
  String get suspendedHowToAppeal => 'Как да обжалваш';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Бележка от нашия екип: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID на решението: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Правило: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Ако смяташ, че сме сгрешили, пиши на $email и посочи потребителското си име.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Ако смяташ, че сме сгрешили, пиши на $email до $deadline. Посочи ID на решението и потребителското си име. Обжалването е безплатно и всяка жалба се преглежда от човек.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Ако смяташ, че сме сгрешили, пиши на $email до $deadline. Ако можеш, пиши от имейл адреса на акаунта си и посочи ID на решението. Обжалването е безплатно и всяка жалба се преглежда от човек.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'За да поискаш да изтрием акаунта и данните ти, пиши на $email от адреса на акаунта си.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'За да поискаш да изтрием акаунта и данните ти, пиши на $email и посочи потребителското си име.';
  }

  @override
  String get suspendedBackToLogin => 'Обратно към влизане';

  @override
  String get forgotPasswordTitle => 'Забравена парола?';

  @override
  String get forgotPasswordDescription =>
      'Въведи имейл адреса си и ще ти изпратим линк за нулиране на паролата.';

  @override
  String get forgotPasswordSubmit => 'Изпращане на линк за нулиране';

  @override
  String get forgotPasswordSentTitle => 'Провери имейла си';

  @override
  String get forgotPasswordSentDescription =>
      'Изпратихме инструкции за нулиране на паролата на вашия имейл адрес. Моля, проверете входящата си поща и следвайте връзката, за да нулирате паролата си.';

  @override
  String get forgotPasswordBackToLogin => 'Върни се към влизане';

  @override
  String get resetPasswordTitle => 'Задаване на нова парола';

  @override
  String get resetPasswordDescription =>
      'Въведете новата си парола по-долу, за да завършите процеса на нулиране.';

  @override
  String get resetPasswordNewPassword => 'Нова парола';

  @override
  String get resetPasswordConfirm => 'Потвърди новата парола';

  @override
  String get resetPasswordSubmit => 'Нулиране на парола';

  @override
  String get resetPasswordMismatch => 'Паролите не съвпадат.';

  @override
  String get recoverAccountTitle => 'Възстановете акаунта си';

  @override
  String get recoverAccountDescription =>
      'Въведете вашето потребителско име и ключ за възстановяване от комплекта си за възстановяване, след което изберете нова парола.';

  @override
  String get recoverAccountNoKit =>
      'Нямате комплект за възстановяване? Поискайте от администратор на този сървър връзка за нулиране на паролата.';

  @override
  String get recoveryKitTitle => 'Вашият комплект за възстановяване';

  @override
  String get recoveryKitCreatedDescription =>
      'Ако забравите паролата си, този комплект е единственият начин да влезете отново в акаунта си. Съхранявайте го на сигурно място, например в мениджър на пароли или като разпечатка.';

  @override
  String get recoveryKitReplacedDescription =>
      'Старият ви комплект за възстановяване вече не работи. Съхранявайте този нов на сигурно място.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Паролата ви е нулирана. Старият ви комплект за възстановяване вече не работи. Съхранявайте този нов някъде на сигурно място.';

  @override
  String get recoveryKitWarning =>
      'Всеки с този ключ може да нулира паролата ви. Никога не го споделяйте.';

  @override
  String get recoveryKitKeyLabel => 'Ключ за възстановяване';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Резервен комплект на $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Пазете тази страница на сигурно място. Ако забравите паролата си, можете да я използвате, за да влезете отново в профила си. Всеки, който има този ключ за възстановяване, може да нулира паролата ви, така че никога не го споделяйте.';

  @override
  String get recoveryKitInstanceLabel => 'Инстанция';

  @override
  String get recoveryKitCreatedAtLabel => 'Създадена';

  @override
  String get recoveryKitQrCaption =>
      'Сканирайте, за да отворите страницата за възстановяване с попълнени данни.';

  @override
  String get recoveryKitStepsTitle => 'Как да възстановите акаунта си';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Отидете на $recoverUrl или сканирайте QR кода.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Въведете вашето потребителско име и този ключ за възстановяване.';

  @override
  String get recoveryKitStepPassword =>
      'Изберете нова парола. Ще получите нов комплект за възстановяване и този ще спре да работи.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Резервни кодове за двуфакторна автентикация';

  @override
  String get recoveryKitBackupCodesNote =>
      'Всеки код работи еднократно вместо приложението ви за удостоверяване.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Не успяхме да заредим резервните ви кодове.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Включи резервните ми кодове за двуфакторно удостоверяване в запазеното изображение';

  @override
  String get recoveryKitCopy => 'Копирай';

  @override
  String get recoveryKitCopied => 'Ключът за възстановяване е копиран';

  @override
  String get recoveryKitSaveImage => 'Запази изображение';

  @override
  String get recoveryKitSaved => 'Комплектът за възстановяване е запазен';

  @override
  String get recoveryKitSavedToPhotos =>
      'Комплектът за възстановяване е запазен в снимките';

  @override
  String get recoveryKitSaveFailed =>
      'Комплектът за възстановяване не можа да бъде запазен. Опитай отново или копирай ключа.';

  @override
  String get recoveryKitAcknowledge =>
      'Съхраних комплекта си за възстановяване на сигурно място';

  @override
  String get recoveryKitCreateFailed =>
      'Не успяхме да създадем вашия комплект за възстановяване. Можете да създадете такъв по-късно в настройките на профила си.';

  @override
  String get recoveryKitSectionTitle => 'Комплект за възстановяване';

  @override
  String get recoveryKitSectionDescription =>
      'Позволява ви да нулирате паролата си, ако я забравите.';

  @override
  String get recoveryKitNone => 'Все още нямате комплект за възстановяване';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Създадено $time';
  }

  @override
  String get recoveryKitCreate => 'Създай комплект за възстановяване';

  @override
  String get recoveryKitCreateNew => 'Създай нов комплект';

  @override
  String get recoveryKitReplaceTitle =>
      'Създаване на нов комплект за възстановяване?';

  @override
  String get recoveryKitReplaceDescription =>
      'Настоящият ви комплект спира да работи веднага щом бъде създаден нов.';

  @override
  String get recoveryKitReminderTitle => 'Запазете комплект за възстановяване';

  @override
  String get recoveryKitReminderBody =>
      'В профила ви няма имейл адрес. Ако забравите паролата си, комплектът за възстановяване е единственият начин да влезете отново. Отнема само минута.';

  @override
  String get registerUsernameSignInHint =>
      'Влизате с това потребителско име. Изберете такова, което ще запомните.';

  @override
  String get registerUsernameTaken => 'Това потребителско име вече е заето';

  @override
  String get registerUsernameAvailable => 'Това потребителско име е налично';

  @override
  String get claimAccountUsernameDescription =>
      'Заяви своя акаунт, като избереш потребителско име и парола. С тях ще влизаш в системата, така че избери такива, които ще помниш.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Акаунтът ви все още не е заявен. Без потребителско име и парола няма да можете да влезете от други устройства и може да загубите достъп до акаунта си. Заявете акаунта си сега, за да го защитите.';

  @override
  String get registerTitle => 'Създаване на акаунт';

  @override
  String get registerDisplayName => 'Показвано име (по избор)';

  @override
  String get registerDisplayNameHint => 'Как да те наричат?';

  @override
  String get registerUsername => 'Потребителско име (по избор)';

  @override
  String get registerUsernameHint =>
      'Остави празно за случайно потребителско име';

  @override
  String get registerUsernameTagHint =>
      'Ще бъде добавен автоматично 4-цифрен етикет, за да се гарантира уникалност';

  @override
  String get registerDateOfBirth => 'Дата на раждане';

  @override
  String get registerDateOfBirthDone => 'Готово';

  @override
  String get registerDateOfBirthNotSet => 'Не е зададено';

  @override
  String get registerMonth => 'Месец';

  @override
  String get registerDay => 'Ден';

  @override
  String get registerYear => 'Година';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Съгласен съм с <terms>Условията за ползване</terms> и <privacy>Политиката за поверителност</privacy>',
      'terms': 'Съгласен съм с <terms>Условията за ползване</terms>',
      'other': 'Съгласен съм с <privacy>Политиката за поверителност</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Съгласявам се, че тази инстанция не толерира неприемливо съдържание или потребители, които злоупотребяват, и че администраторите ѝ могат да премахват съдържание и акаунти, които нарушават тези правила.';

  @override
  String get registerConfirmPassword => 'Потвърди паролата';

  @override
  String get registerSubmit => 'Създаване на акаунт';

  @override
  String get registerHaveAccount => 'Вече имаш акаунт? ';

  @override
  String get registerPendingApproval =>
      'Заявката ти за акаунт чака одобрение. Можеш да влезеш, след като администратор я одобри.';

  @override
  String get registerClosed =>
      'Регистрацията в момента е затворена. Използвай линк за регистрация от администратор, за да създадеш акаунт.';

  @override
  String get passkeyNoCredentials =>
      'Не са намерени пароли за това приложение. Вместо това влезте с имейл и парола.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'На това устройство няма ключ за достъп за този акаунт. Използвай устройството или мениджъра на пароли, в който си го запазил.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passkeys не се поддържат на това устройство.';

  @override
  String get passkeyDomainNotAssociated =>
      'Passkeys не са конфигурирани за това приложение. Вместо това влезте с имейл и парола.';

  @override
  String get passkeyTimeout =>
      'Изтече времето за удостоверяване с ключ за достъп. Моля, опитайте отново.';

  @override
  String get passkeyFailed =>
      'Неуспешна автентикация с пропуск. Моля, опитайте отново.';

  @override
  String get errorUnableToCreateAccount =>
      'Неуспешно създаване на акаунт. Моля, опитайте отново.';

  @override
  String get errorUnableToSignIn =>
      'Не може да се влезе в момента. Моля, опитайте отново.';

  @override
  String get errorServiceUnavailable =>
      'Тази инстанция е временно недостъпна. Опитайте отново след малко.';

  @override
  String get errorInvalidEmailOrPassword => 'Невалиден имейл или парола.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Невалидно потребителско име или парола.';

  @override
  String get errorUnableToSendResetLink =>
      'Не успяхме да изпратим връзка за нулиране. Моля, опитайте отново.';

  @override
  String get errorUnableToResetPassword =>
      'Не може да се нулира паролата. Моля, опитайте отново.';

  @override
  String get embedInviteJoin => 'Присъединяване към общността';

  @override
  String get embedInviteGoTo => 'Към общността';

  @override
  String embedInviteOnline(String count) {
    return '$count онлайн';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount членове',
      one: '$formattedCount член',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Неизвестна покана';

  @override
  String get embedInviteUnknownSubtitle => 'Опитай да поискаш нова покана.';

  @override
  String get embedInviteHiddenTitle => 'Invite hidden';

  @override
  String get embedInviteHiddenSubtitle => 'Streamer mode hides invites.';

  @override
  String get inviteLinkHidden => 'Invite link hidden';

  @override
  String get embedInviteUnavailable => 'Поканата е недостъпна';

  @override
  String get embedInviteJoinGroup => 'Присъединяване към групата';

  @override
  String get embedInviteAlreadyJoined => 'Вече си член';

  @override
  String get embedInviteDisabled => 'Поканите са деактивирани';

  @override
  String get embedInvitePaused => 'Поканите за тази общност са на пауза.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName откри потенциална атака, така че новите потребители не могат да се присъединят в момента.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Тази общност е спряла поканите. Можеш да опиташ отново по-късно.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName засече потенциална атака в тази общност. Поканите са на пауза, така че в момента не могат да се присъединяват нови потребители.';
  }

  @override
  String get inviteAcceptTitle => 'Имаш покана да се присъединиш към';

  @override
  String get inviteAcceptJoinButton => 'Присъединяване към общността';

  @override
  String get inviteAcceptGoToButton => 'Към общността';

  @override
  String get inviteAcceptInvitesPaused => 'Поканите са на пауза';

  @override
  String get inviteAcceptNotFoundTitle => 'Невалидна покана';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Тази покана може да е изтекла или невалидна.';

  @override
  String get invalidDeepLinkTitle => 'Връзката не може да бъде отворена';

  @override
  String get invalidDeepLinkDescription =>
      'Връзката може да е невалидна, да е достъпна само в уеб или да нямате достъп. Проверете връзката и опитайте отново.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Към начало';

  @override
  String get inviteAcceptJoinGroupButton => 'Присъединяване към групата';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Поканен си да се присъединиш към групов личен разговор от $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'някой';

  @override
  String get mentionUnknownChannel => 'неизвестен-канал';

  @override
  String get channelAccessDeniedTitle => 'Достъпът до канала е отказан';

  @override
  String get channelAccessDeniedDescription =>
      'Нямаш достъп до канала, където е изпратено това съобщение.';

  @override
  String get messageJumpLinkNoAccess => 'Няма достъп';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Споделена тема';

  @override
  String get embedThemeWebOnly =>
      'Темите могат да се импортират само в уеб или настолната версия.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Визионер (доживотно $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дни $productName',
      one: '$count ден $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count седмици $productName',
      one: '$count седмица $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месеца $productName',
      one: '$count месец $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count години $productName',
      one: '$count година $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'От $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Натисни, за да вземеш подаръка си!';

  @override
  String get embedGiftAlreadyRedeemed => 'Вече е осребрен';

  @override
  String get embedGiftClaimAccountHelp =>
      'Заяви акаунта си, за да осребриш този подарък.';

  @override
  String get embedGiftClaim => 'Вземи подарък';

  @override
  String get embedGiftClaimAccount => 'Заяви акаунта си, за да осребриш';

  @override
  String get embedGiftUnknownTitle => 'Неизвестен подарък';

  @override
  String get embedGiftUnknownSubtitle =>
      'Този код за подарък е невалиден или вече е използван.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Поискай подаръка си, за да активираш своя $productName абонамент!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Този подарък вече е взет.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Този подарък не може да бъде получен в приложението за iOS. Можеш да го получиш в настолното приложение.';

  @override
  String get giftAcceptMaybeLater => 'Може би по-късно';

  @override
  String get giftRedeemedToast => 'Подаръкът е осребрен!';

  @override
  String get giftRedeemInvalidTitle => 'Невалиден код за подарък';

  @override
  String get giftRedeemInvalidMessage =>
      'Този код е невалиден или вече е използван.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Подаръкът вече е осребрен';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Този код вече е осребрен.';

  @override
  String get giftRedeemNotFoundTitle => 'Подаръкът не е намерен';

  @override
  String get giftRedeemNotFoundMessage => 'Този код не съществува.';

  @override
  String get giftRedeemFailedTitle => 'Неуспешно осребряване на подарък';

  @override
  String get giftRedeemFailedMessage =>
      'Подаръкът не можа да бъде осребрен. Опитай отново.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Не можеш да осребриш този подарък';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Акаунтите Visionary не могат да осребряват Plutonium подаръци. Копирайте връзката, за да я споделите с приятел вместо това.';

  @override
  String get giftCopyLink => 'Копирай линк за подарък';

  @override
  String get privacySettings => 'Настройки за поверителност';

  @override
  String get privacyDirectMessages => 'Директни съобщения';

  @override
  String get privacyDirectMessagesDescription =>
      'Позволи лични съобщения от други членове в тази общност';

  @override
  String get privacyBotDirectMessages => 'Директни съобщения от ботове';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Позволи на ботове от тази общност да ти изпращат лични съобщения';

  @override
  String get privacyMutualDmsDisabled =>
      'Администраторите на общността са деактивирали получаването на лични съобщения само от взаимни членове в тази общност.';

  @override
  String get communityDebug => 'Отстраняване на грешки в общността';

  @override
  String get copiedToClipboard => 'Копирано в клипборда';

  @override
  String get notificationSettings => 'Настройки за известия';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Изключване на известията за $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Заглушаването на общност предотвратява появата на индикатори за непрочетени съобщения и известия, освен ако не сте споменати';

  @override
  String get notificationCommunitySettings =>
      'Настройки за известия на общността';

  @override
  String get notificationAllMessages => 'Всички съобщения';

  @override
  String get notificationOnlyMentions => 'Само споменавания';

  @override
  String get notificationNothing => 'Нищо';

  @override
  String get notificationSuppressEveryone => 'Потисни @everyone и @here';

  @override
  String get notificationSuppressRoles => 'Потисни всички споменавания на роли';

  @override
  String get notificationMobilePush => 'Мобилни push известия';

  @override
  String get notificationOverrides => 'Персонализирани известия';

  @override
  String get notificationSelectChannel => 'Избери канал или категория';

  @override
  String get notificationOnlyAtMentions => 'Само @споменавания';

  @override
  String get notificationMuteChannel => 'Изключване на известията за канала';

  @override
  String get notificationUnmuteChannel => 'Включване на известията за канала';

  @override
  String get notificationUseCategoryDefault =>
      'Използване на настройката по подразбиране за категорията';

  @override
  String get notificationUseCommunityDefault =>
      'Използвай общи настройки на общността';

  @override
  String get notificationNoCategory => 'Без категория';

  @override
  String get dmMarkAsRead => 'Маркирай като прочетено';

  @override
  String get dmMuteConversation => 'Изключване на известията за DM';

  @override
  String get dmUnmuteConversation => 'Включване на известията за DM';

  @override
  String get dmPinDm => 'Закачи DM';

  @override
  String get dmUnpinDm => 'Откачи DM';

  @override
  String get dmAlwaysShowInSidebar => 'Винаги показвай в страничната лента';

  @override
  String get dmRemoveFromAlwaysShown => 'Премахни от винаги показване';

  @override
  String get dmCloseDm => 'Затваряне на DM';

  @override
  String get dmCloseDmConfirmTitle => 'Затваряне на DM';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да затворите личния си чат с $username? Винаги можете да го отворите отново по-късно.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Да изтриеш ли съобщенията си в този разговор?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Това ще изтрие завинаги всяко съобщение, което си изпращал в този разговор. Това действие не може да бъде отменено.';

  @override
  String get dmCopyChannelId => 'Копирай ID на канала';

  @override
  String get dmChannelIdCopied => 'ID на канала е копирано';

  @override
  String get dmCopyUserId => 'Копирай ID на потребителя';

  @override
  String get dmUserIdCopied => 'ID на потребителя е копирано';

  @override
  String get dmViewProfile => 'Преглед на профила';

  @override
  String get dmVoiceCall => 'Започване на гласово повикване';

  @override
  String get incomingVoiceCallTitle => 'Входящо гласово повикване';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Приемане';

  @override
  String get incomingVoiceCallDecline => 'Отхвърляне';

  @override
  String get incomingVoiceCallLabel => 'Входящо повикване';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Игнориране';

  @override
  String get directVoiceCallNotEligible =>
      'Това обаждане не може да бъде стартирано в момента. Опитайте отново след малко.';

  @override
  String get voiceJoinCallFailed =>
      'Не успяхме да се свържем с това обаждане. Проверете връзката си и опитайте отново.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Не успяхме да се присъединим към този разговор. Проверете връзката си и опитайте отново.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Не успяхме да актуализираме това обаждане в сървъра. Проверете връзката си и опитайте отново.';

  @override
  String get dmAddNote => 'Добавяне на бележка';

  @override
  String get dmEditGroup => 'Редактиране на групата';

  @override
  String get dmInviteToCommunity => 'Покани в общността';

  @override
  String get dmBlock => 'Блокиране';

  @override
  String get dmLeaveGroup => 'Напускане на групата';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Изпратена покана за $communityName';
  }

  @override
  String get dmInviteSendFailed =>
      'Поканата не можа да бъде изпратена. Опитай отново.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count членове',
      one: '$count член',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'За 15 минути';

  @override
  String get dmMuteFor30Min => 'За 30 минути';

  @override
  String get dmMuteFor1Hour => 'За 1 час';

  @override
  String get dmMuteFor3Hours => 'За 3 часа';

  @override
  String get dmMuteFor4Hours => 'За 4 часа';

  @override
  String get dmMuteFor8Hours => 'За 8 часа';

  @override
  String get dmMuteFor24Hours => 'За 24 часа';

  @override
  String get dmMuteFor3Days => 'За 3 дни';

  @override
  String get dmMuteForever => 'Докато не го включа отново';

  @override
  String get dmPinGroupDm => 'Закачи груповото DM';

  @override
  String get dmUnpinGroupDm => 'Откачи груповото DM';

  @override
  String get dmUnnamedGroup => 'Група без име';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Групата на $resolvedName';
  }

  @override
  String get dmFavoriteDm => 'Добави DM в любими';

  @override
  String get dmUnfavoriteDm => 'Премахни DM от любими';

  @override
  String get dmFavoriteGroupDm => 'Добави груповото DM в любими';

  @override
  String get dmUnfavoriteGroupDm => 'Премахни груповото DM от любими';

  @override
  String get dmChangeFriendNickname => 'Промяна на прякор на приятел';

  @override
  String get dmRemoveFriend => 'Премахване от приятели';

  @override
  String get dmAddFriend => 'Добавяне на приятел';

  @override
  String get dmAcceptFriendRequest => 'Приемане на покана за приятелство';

  @override
  String get dmIgnoreFriendRequest => 'Игнориране на покана за приятелство';

  @override
  String get dmFriendRequestSent => 'Поканата за приятелство е изпратена';

  @override
  String get dmUnblock => 'Отблокиране';

  @override
  String get dmDebugUser => 'Отстраняване на грешки за потребител';

  @override
  String get dmDebugChannel => 'Отстраняване на грешки в канала';

  @override
  String get dmDebugCategory => 'Отстраняване на грешки в категория';

  @override
  String get dmPinned => 'DM е закачено';

  @override
  String get dmUnpinned => 'DM е откачено';

  @override
  String get dmMuted => 'Заглушен ЛС';

  @override
  String get dmUnmuted => 'DM е вече без звук';

  @override
  String get dmRemoveFriendConfirmTitle => 'Премахване от приятели';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да премахнете $username като приятел?';
  }

  @override
  String get dmBlockConfirmTitle => 'Блокиране на потребител';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да блокирате $username? Те няма да могат да ви пишат или да ви изпращат заявки за приятелство.';
  }

  @override
  String get dmFriendRequestSentToast => 'Поканата за приятелство е изпратена';

  @override
  String get dmAddFriends => 'Добавяне на приятели';

  @override
  String get addFriendSheetTitle => 'Добавяне на приятел';

  @override
  String get addFriendUsernameLabel => 'Потребителско име на приятел';

  @override
  String get addFriendSendRequest => 'Изпращане на покана';

  @override
  String get addFriendNoUserFound =>
      'Няма потребител с това потребителско име.';

  @override
  String get addFriendInvalidUsername =>
      'Въведете валидно потребителско име (Потребителско име#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Поканата за приятелство е изпратена';

  @override
  String get addFriendClaimTitle => 'Заяви акаунта си';

  @override
  String get addFriendClaimDescription =>
      'Заяви акаунта си, за да изпращаш покани за приятелство.';

  @override
  String get addFriendVerifyTitle => 'Потвърди имейла си';

  @override
  String get addFriendVerifyDescription =>
      'Трябва да потвърдиш имейл адреса си, преди да можеш да изпращаш покани за приятелство.';

  @override
  String get addFriendVerifyEmail => 'Потвърди имейла';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Входящи заявки за приятелство ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Изходящи заявки за приятелство ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Входяща покана за приятелство';

  @override
  String get addFriendOutgoingStatus => 'Поканата за приятелство е изпратена';

  @override
  String get addFriendViewProfile => 'Преглед на профила';

  @override
  String get addFriendAccept => 'Приемане';

  @override
  String get addFriendIgnore => 'Игнориране';

  @override
  String get addFriendAcceptTitle => 'Приемане на покана за приятелство';

  @override
  String get addFriendIgnoreTitle => 'Игнориране на покана за приятелство';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Да приемеш ли поканата за приятелство от $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Да игнорираш ли поканата за приятелство от $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Отмяна на поканата';

  @override
  String get addFriendCancelRequestFailed =>
      'Поканата за приятелство не можа да бъде отменена. Опитай отново.';

  @override
  String get addFriendNotAcceptingRequests =>
      'В момента не приемат покани за приятелство.';

  @override
  String get addFriendUnblockFirst =>
      'Първо го отблокирай, за да изпратиш покана за приятелство.';

  @override
  String get addFriendCannotSendToSelf =>
      'Не можеш да си изпратиш покана за приятелство.';

  @override
  String get addFriendAlreadyFriends => 'Вече сте приятели с този потребител.';

  @override
  String get addFriendClaimToSend =>
      'Завърши регистрацията, за да изпращаш покани за приятелство.';

  @override
  String get addFriendVerifyToSend =>
      'Потвърди имейла си, преди да изпращаш покани за приятелство.';

  @override
  String get addFriendFriendsListFull =>
      'Твоят списък с приятели или този на другия потребител е пълен. Премахни някого и опитай отново.';

  @override
  String get addFriendSendFailedTitle =>
      'Поканата за приятелство не можа да бъде изпратена';

  @override
  String get addFriendSendFailedMessage =>
      'Поканата за приятелство не можа да бъде изпратена. Опитай отново.';

  @override
  String get userTagBot => 'БОТ';

  @override
  String get userTagSystem => 'Система';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Намери емоджито на мечтите си';

  @override
  String get emojiSearchEmpty =>
      'Няма емоджита, които да отговарят на търсенето ви';

  @override
  String get emojiAutocompleteDefaultLabel => 'Емоджи по подразбиране';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Това е емоджи по подразбиране във $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Това емоджи е от тази общност. Можете да го използвате навсякъде.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Това е персонализирано емоджи от общност.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Това е персонализирано емоджи от общност. Помолете автора за покана, за да използвате това емоджи.';

  @override
  String get emojiInfoFromHeader => 'Това емоджи е от';

  @override
  String get emojiInfoDiscoverableCommunity => 'Включена в „Разглеждане“';

  @override
  String get emojiInfoPrivateCommunity => 'Частна общност';

  @override
  String get emojiInfoVerifiedCommunity => 'Верифицирана общност';

  @override
  String get emojiInfoAddToFavorites => 'Добавяне към любими';

  @override
  String get emojiInfoRemoveFromFavorites => 'Премахване от любими';

  @override
  String get emojiFrequentlyUsed => 'Често използвани';

  @override
  String get emojiTabGifs => 'GIF файлове';

  @override
  String get emojiTabMedia => 'Медия';

  @override
  String get emojiTabStickers => 'Стикери';

  @override
  String get emojiTabEmojis => 'Емоджита';

  @override
  String get gifPickerSearch => 'Търсене на GIF файлове';

  @override
  String get gifPickerSearchKlipy => 'Търсене в Klipy';

  @override
  String get gifPickerSearchTenor => 'Търсене в Tenor';

  @override
  String get gifPickerFavorites => 'Любими';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Все още няма любими GIF файлове';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Отбележете GIF със звезда, за да го видите тук.';

  @override
  String get gifPickerTrending => 'Популярни GIF файлове';

  @override
  String get gifPickerNoResultsTitle => 'Няма резултати от търсенето';

  @override
  String get gifPickerNoResultsDescription => 'Опитай с друг термин за търсене';

  @override
  String get gifPickerLoadFailedTitle => 'Не успяхме да заредим GIF файлове';

  @override
  String get gifPickerLoadFailedBody => 'Провери връзката си и опитай отново.';

  @override
  String get emojiCategoryPeople => 'Хора';

  @override
  String get emojiCategoryNature => 'Природа';

  @override
  String get emojiCategoryFood => 'Храна и напитки';

  @override
  String get emojiCategoryActivity => 'Дейности';

  @override
  String get emojiCategoryTravel => 'Пътуване и места';

  @override
  String get emojiCategoryObjects => 'Обекти';

  @override
  String get emojiCategorySymbols => 'Символи';

  @override
  String get emojiCategoryFlags => 'Знамена';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Отключи $emojiCount от $communityCount с Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Не показвай отново';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count персонализирани емоджита',
      one: '$count персонализирано емоджи',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count общности',
      one: '$count общност',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Намери идеалния стикер';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Няма налични стикери';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Присъедини се към общност със стикери, за да ги използваш тук.';

  @override
  String get stickerPickerEmptyHereTitle => 'Няма налични стикери';

  @override
  String get stickerPickerEmptyHereBody =>
      'В този разговор няма налични стикери.';

  @override
  String get stickerPickerNoResultsTitle => 'Няма намерени стикери';

  @override
  String get stickerPickerNoResultsBody => 'Опитай с друга дума за търсене.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Отключи $stickerCount от $communityCount с Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стикера',
      one: '$count стикер',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Предупреждение за външен линк';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Предстои да напуснеш $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Външните връзки могат да бъдат опасни. Моля, бъдете внимателни.';

  @override
  String get externalLinkWarningDestinationUrl => 'Целеви URL адрес:';

  @override
  String get externalLinksSectionTitle => 'Външни връзки';

  @override
  String get externalLinksSectionDescription =>
      'Конфигуриране как се обработват предупрежденията за външни връзки.';

  @override
  String get externalLinkWarningTrustPrefix => 'Винаги се доверявай ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — пропусни това предупреждение следващия път';

  @override
  String get externalLinkVisitSite => 'Посети сайта';

  @override
  String get externalLinkTrustAllLabel => 'Доверяване на всички външни линкове';

  @override
  String get externalLinkStripTrackingLabel =>
      'Премахване на параметри за проследяване от URL адреси';

  @override
  String get externalLinkStripTrackingDescription =>
      'Автоматично премахване на параметри за проследяване (като utm_source, fbclid, gclid) от URL адресите в съобщенията, които изпращаш. Изчиства линка, преди да стигне до някой друг.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Да се довериш ли на всички външни линкове?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Това ще направи всички външни линкове доверени и ще пропуска предупреждението за всеки домейн. Съществуващите ти доверени домейни ще бъдат заменени. Това е по-малко сигурно.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Доверяване на всички';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Да спреш ли да се доверяваш на всички линкове?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Предупрежденията за външни линкове ще се показват отново. Ще трябва да добавиш надеждни домейни поотделно.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Изключване на „Доверяване на всички“';

  @override
  String get externalLinkTrustedAllDescription =>
      'Всички външни линкове са надеждни. Няма да се показват предупреждения.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Имате $count доверен(и) домейн(а). Добавете още, като отметнете квадратчето при посещение на външни връзки.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Когато е активирано, няма да се показват предупреждения за външни връзки. Това е по-малко сигурно.';

  @override
  String get imageFileTooLarge =>
      'Файлът с изображение е твърде голям. Моля, изберете файл, по-малък от 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Анимираните аватари изискват Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Анимираните банери изискват Plutonium';

  @override
  String get animatedAvifNotSupported => 'Анимиран AVIF не се поддържа';

  @override
  String get animatedAvifNotSupportedBody =>
      'Изрязването и завъртането на анимирани AVIF файлове все още не се поддържа. Ако продължите, файлът ще бъде качен в оригиналния си вид.';

  @override
  String get uploadAsIs => 'Качи без промени';

  @override
  String get croppingAnimatedNotSupported =>
      'Анимирани изображения не могат да бъдат изрязвани. Ще бъде използвано оригиналното изображение.';

  @override
  String get cropAvatar => 'Изрязване на аватар';

  @override
  String get cropBanner => 'Изрязване на банер';

  @override
  String get skip => 'Пропусни';

  @override
  String get crop => 'Изрежи';

  @override
  String get cropTouchHint =>
      'Прищипете, за да увеличите, плъзнете, за да преместите';

  @override
  String get cropMouseHint =>
      'Плъзнете ъглите, за да промените размера, плъзнете вътре, за да преместите';

  @override
  String get changeYourFluxerTag => 'Промяна на потребителско име';

  @override
  String get fluxerTagDescriptionBase =>
      'Потребителските имена могат да съдържат само букви (a-z, A-Z), цифри (0-9) и долни черти. В потребителските имена не се прави разлика между главни и малки букви.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Потребителските имена могат да съдържат само букви (a-z, A-Z), цифри (0-9) и долни черти. Потребителските имена не правят разлика между малки и главни букви. Можете да изберете всеки наличен 4-цифрен таг от #0000 до #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Потребителските имена могат да съдържат само букви (a-z, A-Z), цифри (0-9) и долни черти. Потребителските имена не правят разлика между главни и малки букви. Можете да изберете всяка налична 4-цифрена таг от #0001 до #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Между $min и $max знака';
  }

  @override
  String get validationAllowedChars =>
      'Само букви (a-z, A-Z), цифри (0-9) и долни черти (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Потребителското име е заето';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Потребителското име $username#$discriminator вече е заето. Продължаването ще преизбере автоматично вашия дискриминатор.';
  }

  @override
  String get customTagIsTemporary => 'Персонализираният етикет е временен';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Вашият персонализиран 4-цифрен таг е наличен само докато абонаментът ви за Plutonium е активен. Когато абонаментът ви изтече на $date, тагът ви ще се върне към случайно присвоен номер след 3-дневен гратисен период.';
  }

  @override
  String get customTagTemporaryBody =>
      'Вашият персонализиран 4-цифрен таг е наличен само докато абонаментът ви за Plutonium е активен. Когато абонаментът ви изтече, тагът ви ще се върне към случайно присвоен номер след 3-дневен гратисен период.';

  @override
  String get iUnderstandContinue => 'Разбирам, продължи';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Ако запазите това потребителско име, вашият персонализиран 4-цифрен таг ще се върне към случайно число, когато абонаментът ви за Plutonium приключи. Ако абонаментът ви не бъде подновен, ще имате 3-дневен гратисен период, преди тагът да се промени.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Вашият персонализиран 4-цифрен таг (#$discriminator) е активен, докато абонаментът ви за Plutonium е активен. Ако абонаментът ви приключи или не бъде подновен след 3-дневен гратисен период, тагът ви ще се върне към произволен номер.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Персонализирайте своя 4-цифрен таг или го запазете при смяна на потребителското си име';

  @override
  String get fluxerTagUpdated => 'Потребителското име е актуализирано';

  @override
  String get fluxerTagUpdateFailed =>
      'Неуспешно обновяване на потребителското име. Моля, опитайте отново.';

  @override
  String get continueAction => 'Продължи';

  @override
  String get profileCustomizationTitle => 'Персонализиране на профила';

  @override
  String get profileCustomizationDescription =>
      'Редактирай изгледа на профила си и виж предварителен преглед на живо';

  @override
  String get usernameLabel => 'Потребителско име';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Заяви акаунта си, за да промениш потребителското си име';

  @override
  String get changeFluxerTag => 'Промяна на потребителско име';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Персонализирайте своя 4-цифрен таг (#$discriminator) по ваш вкус с Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Промени потребителското си име и 4-цифрен етикет';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Вашият персонализиран таг (#$discriminator) е свързан с вашия Plutonium абонамент и ще се върне към случаен таг, ако изтече.';
  }

  @override
  String get displayNameLabel => 'Показвано име';

  @override
  String get pronounsLabel => 'Местоимения';

  @override
  String get avatarLabel => 'Аватар';

  @override
  String get changeAvatar => 'Смяна на аватара';

  @override
  String get removeAvatar => 'Премахване на аватара';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Макс. 10 MB. Препоръчително: 512×512px';

  @override
  String get bannerLabel => 'Банер';

  @override
  String get changeBanner => 'Смяна на банера';

  @override
  String get removeBanner => 'Премахване на банер';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Макс. 10MB. Минимум: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Цвят на акцента';

  @override
  String get accentColorDescription =>
      'Персонализира цвета на рамката и банера в профила ти';

  @override
  String get aboutMeLabel => 'За мен';

  @override
  String get aboutMeHelperText =>
      'Можеш да използваш линкове, емоджита и Markdown.';

  @override
  String get emojiPickerTitle => 'Емотикони';

  @override
  String get profileBadgesSettingsTitle => 'Значки';

  @override
  String get profileBadgesSettingsDescription =>
      'Избери кои значки виждат другите в профила ти.';

  @override
  String get profileBadgesSettingsEmpty => 'Все още нямаш значки.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Значките ти не можаха да се заредят.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Показване на $badgeLabel в профила ти';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Покажи всички значки';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count още значки, покажи всички',
      one: '+$count още значка, покажи всички',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Показва се само когато значката ти Visionary е видима и не е маскирана като абонамент.';

  @override
  String get plutoniumBadgePrivacyTitle =>
      'Поверителност на значката Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Контролирайте как се показва вашият Plutonium значка на другите';

  @override
  String get hidePlutoniumBadgeLabel => 'Скрий напълно значката Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Напълно скрийте значката си Plutonium от други потребители';

  @override
  String get hidePlutoniumPurchaseDate =>
      'Скрий датата на покупка на Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Скрий датата на покупка на Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Премахни кога за първи път си купил Plutonium от значката си';

  @override
  String get maskVisionaryAsSubscription => 'Маскирай Visionary като абонамент';

  @override
  String get maskVisionaryDescription =>
      'Показване на Visionary като обикновен абонамент';

  @override
  String get hideVisionaryIdBadge => 'Скрий значката „Visionary ID“';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Скрий значката Visionary ID (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription =>
      'Премахване на значката „Visionary ID“';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass от $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Показване на значката в профила ми';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Скрий кога получи своя $operatorPassName';
  }

  @override
  String get operatorPassHideCount => 'Скрий колко пропуска Operator Pass имаш';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Максимум 10 MB. Препоръчително: 512×512 px. Анимирани аватари (GIF) изискват Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Персонализирайте профила си със статично или анимирано банер изображение, за да го отличите.';

  @override
  String get getPlutonium => 'Вземи Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium не може да бъде закупен в тази версия на приложението.';

  @override
  String get profilePreviewLabel => 'Преглед';

  @override
  String get profilePreviewMessage => 'Изпрати съобщение';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Член на $productName от';
  }

  @override
  String get unclaimedAccountTitle => 'Незаявен акаунт';

  @override
  String get unclaimedAccountDescription =>
      'Вашият акаунт все още не е заявен. Без имейл и парола може да загубите достъп. Заявете акаунта си сега, за да го защитите.';

  @override
  String get claimAccount => 'Заяви акаунт';

  @override
  String get profileTypeLabel => 'Тип на профила';

  @override
  String get profileTypeGlobal => 'Глобален профил';

  @override
  String get profileTypeGuildDescription =>
      'Редактираш профила си за тази общност. Той ще е видим само в нея и ще замени глобалния ти профил.';

  @override
  String get communityNicknameLabel => 'Прякор в общността';

  @override
  String get perGuildPremiumUpsellText =>
      'Персонализирането на вашия аватар, банер, цвят на акцента и биография за отделни общности изисква Plutonium. Прякорът и местоименията в общността са безплатни за всички.';

  @override
  String get avatarModeInherit => 'Използване на глобален профил';

  @override
  String get avatarModeCustom => 'Използване на персонализирано изображение';

  @override
  String get avatarModeUnset => 'Не показвай';

  @override
  String get profileSavedToast => 'Профилът е актуализиран';

  @override
  String get sudoTitle => 'Потвърдете самоличността си';

  @override
  String get sudoDescription => 'За да продължите, е необходимо потвърждение.';

  @override
  String get sudoAuthenticatorCode => 'Код за удостоверяване';

  @override
  String get sudoMethodPassword => 'Парола';

  @override
  String get sudoMethodTotp => 'Автентикатор';

  @override
  String get sudoVerificationFailed =>
      'Проверката не успя. Моля, опитайте отново.';

  @override
  String get sudoWrongPassword => 'Паролата е грешна. Опитай отново.';

  @override
  String get sudoEmailCodeSend => 'Изпрати ми код по имейл';

  @override
  String get sudoEmailCodeSent => 'Изпратихме 6-цифрен код на имейл адреса ти.';

  @override
  String get sudoEmailCodeLabel => 'Код от имейла';

  @override
  String get sudoEmailCodeResend => 'Изпрати нов код';

  @override
  String get sudoSsoReauthHint => 'Влез отново, за да потвърдиш, че си ти.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Влез отново';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Вход с $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Влезе в различен акаунт. Влез с акаунта, който използваш тук.';

  @override
  String get sudoPasskeyUnavailable =>
      'Ключовете за достъп от тази инстанция не работят в това приложение. Използвай приложението си за удостоверяване или резервен код, или потвърди през уеб версията.';

  @override
  String get securityAccountTitle => 'Акаунт';

  @override
  String get securityAccountDescription =>
      'Управлявайте имейла, паролата и настройките на акаунта си';

  @override
  String get securitySectionTitle => 'Сигурност';

  @override
  String get securitySectionDescription =>
      'Защитете акаунта си с двуфакторна автентикация и passkeys';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Защитете акаунта си с двуфакторна автентикация';

  @override
  String get securityLoginEmailSectionTitle => 'Имейл настройки';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Управлявайте имейл адреса, който използвате за влизане в $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Имейл адрес';

  @override
  String get securityLoginNoEmailSet => 'Няма зададен имейл адрес';

  @override
  String get securityLoginChangeEmail => 'Промяна на имейл';

  @override
  String get securityLoginAddEmail => 'Добавяне на имейл';

  @override
  String get securityLoginReveal => 'Покажи';

  @override
  String get securityLoginHide => 'Скрий';

  @override
  String get securityLoginPasswordSectionTitle => 'Парола';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Променете паролата си, за да поддържате акаунта си защитен';

  @override
  String get securityLoginCurrentPasswordLabel => 'Текуща парола';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Последно сменена: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Последна промяна: Никога';

  @override
  String get securityLoginNoPasswordSet => 'Няма зададена парола';

  @override
  String get securityLoginChangePassword => 'Смяна на парола';

  @override
  String get securityLoginSetPassword => 'Задаване на парола';

  @override
  String get passwordChangeTitle => 'Смяна на парола';

  @override
  String get passwordChangeIntroDescription =>
      'Ще изпратим код за потвърждение на имейл адреса ви, за да потвърдим самоличността ви, преди да сменим паролата.';

  @override
  String get passwordChangeStart => 'Започни';

  @override
  String get passwordChangeVerifyTitle => 'Потвърди имейла си';

  @override
  String get passwordChangeVerifyDescription =>
      'Въведете кода за потвърждение, изпратен на вашия имейл адрес.';

  @override
  String get passwordChangeVerificationCode => 'Код за потвърждение';

  @override
  String get passwordChangeVerify => 'Потвърди';

  @override
  String get passwordChangeNewPasswordTitle => 'Задаване на нова парола';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Въведете новата си парола по-долу.';

  @override
  String get passwordChangeNewPassword => 'Нова парола';

  @override
  String get passwordChangeConfirmPassword => 'Потвърди новата парола';

  @override
  String get passwordChangeSubmit => 'Смяна на парола';

  @override
  String get passwordChangeSuccess => 'Паролата е сменена';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Паролите не съвпадат';

  @override
  String get passwordChangeInvalidCode => 'Невалиден или изтекъл код';

  @override
  String get emailChangeTitle => 'Промяна на имейл';

  @override
  String get emailChangeIntroDescription =>
      'Ще изпратим кодове за потвърждение, за да проверим самоличността ви, преди да променим имейл адреса ви.';

  @override
  String get emailChangeStart => 'Започни';

  @override
  String get emailChangeVerifyOriginalTitle => 'Потвърди текущия имейл';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Въведете кода за потвърждение, изпратен на текущия ви имейл адрес.';

  @override
  String get emailChangeNewEmailTitle => 'Въведи нов имейл адрес';

  @override
  String get emailChangeNewEmailDescription =>
      'Въведете новия имейл адрес, който искате да използвате.';

  @override
  String get emailChangeNewEmailLabel => 'Нов имейл';

  @override
  String get emailChangeNewEmailSubmit => 'Изпращане на код за потвърждение';

  @override
  String get emailChangeVerifyNewTitle => 'Потвърди нов имейл';

  @override
  String get emailChangeVerifyNewDescription =>
      'Въведете кода за потвърждение, изпратен на новия ви имейл адрес.';

  @override
  String get emailChangeSuccess => 'Имейлът е променен';

  @override
  String get emailChangeInvalidCode => 'Невалиден или изтекъл код';

  @override
  String get resend => 'Изпрати отново';

  @override
  String resendCountdown(int seconds) {
    return 'Препрати ($seconds сек.)';
  }

  @override
  String get verificationCode => 'Код за потвърждение';

  @override
  String get verify => 'Потвърди';

  @override
  String get enable => 'Активиране';

  @override
  String get disable => 'Изключване';

  @override
  String get delete => 'Изтриване';

  @override
  String get save => 'Запазване';

  @override
  String get securityTfaSectionTitle => 'Двуфакторно удостоверяване';

  @override
  String get securityTfaSectionDescription =>
      'Добави допълнително ниво на защита към акаунта си';

  @override
  String get securityTfaAuthenticatorApp => 'Приложение за удостоверяване';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Двуфакторното удостоверяване е включено';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Използвай приложение за удостоверяване, за да генерираш кодове за двуфакторно удостоверяване';

  @override
  String get securityTfaBackupCodes => 'Кодове за възстановяване';

  @override
  String get securityTfaBackupCodesDescription =>
      'Преглед и управление на кодовете за възстановяване на акаунт';

  @override
  String get securityTfaViewCodes => 'Преглед на кодовете';

  @override
  String get securityPasskeysSectionTitle => 'Ключове за достъп';

  @override
  String get securityPasskeysSectionDescription =>
      'Използвайте ключове за вход без парола и двуфакторно удостоверяване';

  @override
  String get securityPasskeysRegistered => 'Регистрирани ключове за достъп';

  @override
  String get securityPasskeysNone => 'Няма регистрирани пароли';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пароли',
      one: 'парола',
    );
    return '$count $_temp0 регистрирани (макс. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Добавяне на ключ за достъп';

  @override
  String securityPasskeysAdded(String date) {
    return 'Добавено: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Последно използван: $date';
  }

  @override
  String get securityPasskeysRename => 'Преименуване';

  @override
  String get securityPasskeysDeleteTitle => 'Изтриване на ключ за достъп';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Сигурни ли сте, че искате да изтриете пропусключа $name?';
  }

  @override
  String get securityPasskeyNameTitle => 'Наименуване на ключа за достъп';

  @override
  String get securityPasskeyNameLabel => 'Име на ключ за достъп';

  @override
  String get securityPasskeyNameHint =>
      'напр. YubiKey, iPhone, служебен компютър';

  @override
  String get securityClaimTitle => 'Функции за сигурност';

  @override
  String get securityClaimDescription =>
      'Заяви акаунта си, за да получиш достъп до функции за сигурност като двуфакторно удостоверяване и ключове за достъп.';

  @override
  String get securityVerifyEmailRequired =>
      'Трябва да потвърдите имейл адреса си, преди да можете да настроите двуфакторна автентикация или пропуск ключове.';

  @override
  String get totpEnableTitle => 'Настройване на приложение за удостоверяване';

  @override
  String get totpEnableDescription =>
      'Сканирайте QR кода с приложението си за удостоверяване, за да генерирате кодове за двуфакторна автентикация.';

  @override
  String get totpEnableCodeLabel => 'Код';

  @override
  String get totpEnableCodeHint =>
      'Въведете 6-цифрения код от приложението си за удостоверяване';

  @override
  String get totpEnableSuccess => 'Двуфакторното удостоверяване е активирано';

  @override
  String get totpDisableTitle => 'Премахване на приложението за удостоверяване';

  @override
  String get totpDisableDescription =>
      'Въведете 6-цифрения код от приложението си за удостоверяване, за да деактивирате двуфакторното удостоверяване.';

  @override
  String get totpDisableSuccess =>
      'Двуфакторното удостоверяване е деактивирано';

  @override
  String get backupCodesTitle => 'Кодове за възстановяване';

  @override
  String get backupCodesWarning =>
      'Ако загубите достъп до приложението си за удостоверяване и нямате тези кодове, ще бъдете завинаги заключени от профила си. Изтеглете ги или ги копирайте сега и ги съхранявайте на сигурно място.';

  @override
  String get backupCodesCopy => 'Копирай';

  @override
  String get backupCodesCopied => 'Резервните кодове са копирани в клипборда';

  @override
  String get backupCodesAcknowledge =>
      'Изтеглих или копирах моите резервни кодове и ги съхраних на сигурно място.';

  @override
  String get backupCodesDone => 'Готово';

  @override
  String get dangerZoneSectionTitle => 'Опасна зона';

  @override
  String get dangerZoneSectionDescription =>
      'Необратими и разрушителни действия';

  @override
  String get dangerZoneDisableTitle => 'Деактивиране на акаунт';

  @override
  String get dangerZoneDisableDescription =>
      'Деактивирай временно акаунта си. Можеш да го активираш отново по-късно, като влезеш пак.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Изтрий акаунта и личните си данни. Можеш да изтриеш и съобщенията си.';

  @override
  String get dangerZoneDeleteIntro =>
      'Акаунтът, профилът и личните ти данни се изтриват. Съобщенията, които не изтриеш, остават там, където си ги изпратил, без името или профила ти.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Изтрий и съобщенията ми';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Изтрива всяко съобщение, което си изпратил в DM, групови DM и общности, заедно с акаунта ти.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'За да запазиш копие на данните си, първо поискай експорт от $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Изтриване след 14 дни';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Можеш да отмениш, като влезеш в рамките на 14-те дни.';

  @override
  String get dangerZoneDeleteSchedule => 'Насрочване на изтриване';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Акаунтът ти се изтрива след периода на изчакване на тази инстанция. Ако влезеш преди това, изтриването се отменя.';

  @override
  String get dangerZoneDeleteNow => 'Изтриване сега';

  @override
  String get dangerZoneDeleteNowConfirmTitle =>
      'Да изтрием ли акаунта ти сега?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Акаунтът ти се изтрива веднага и не може да бъде възстановен.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Абонаментът ти за Plutonium се таксува от Apple. Изтриването на акаунта не го отменя, затова първо го откажи в App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Абонаментът ти за Plutonium се таксува от Google Play. Изтриването на акаунта не го отменя, затова първо го откажи в Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Деактивирането на акаунта ви ще ви отпише от всички сесии. Можете да активирате акаунта си отново по всяко време, като влезете отново.';

  @override
  String get dangerZoneDeleteTitle => 'Изтриване на акаунт';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Акаунтът не може да бъде изтрит';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Ти притежаваш тези общности. Изтрий всяка от тях или я предай на друг член, преди да изтриеш акаунта си.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Докосни общност, за да отвориш настройките ѝ. „Изтриване на общност“ е най-долу. За да я предадеш, отвори „Членове“, докосни член, докосни трите точки в профила му и избери „Прехвърляне на собствеността“.';

  @override
  String get claimAccountTitle => 'Заяви акаунта си';

  @override
  String get claimAccountDescription =>
      'Заяви акаунта си, като добавиш имейл и парола. Ще изпратим код за потвърждение на имейла ти, преди да завършиш.';

  @override
  String get claimAccountEmailLabel => 'Имейл';

  @override
  String get claimAccountPasswordLabel => 'Парола';

  @override
  String get claimAccountSendCode => 'Изпращане на код';

  @override
  String get claimAccountVerifyDescription =>
      'Въведи кода, който изпратихме на имейла ти, за да го потвърдиш. Паролата ти ще бъде зададена, след като кодът бъде потвърден.';

  @override
  String get claimAccountSuccess => 'Акаунтът е заявен успешно';

  @override
  String get genericError => 'Възникна грешка';

  @override
  String get networkErrorMessage => 'Нещо се обърка. Моля, опитайте отново.';

  @override
  String get invalidCode => 'Невалиден код';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count години',
      one: 'преди $count година',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count месеца',
      one: 'преди $count месец',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count дни',
      one: 'преди $count ден',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count часа',
      one: 'преди $count час',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count минути',
      one: 'преди $count минута',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count седмици',
      one: 'преди $count седмица',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'след $count минути',
      one: 'след $count минута',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'след $count часа',
      one: 'след $count час',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'след $count дни',
      one: 'след $count ден',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'след $count седмици',
      one: 'след $count седмица',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'след $count месеца',
      one: 'след $count месец',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'след $count години',
      one: 'след $count година',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'току-що';

  @override
  String get authorizedAppsTitle => 'Оторизирани приложения';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Тези приложения имат достъп до вашия акаунт в $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Няма оторизирани приложения';

  @override
  String get authorizedAppsEmptyDescription =>
      'Нямаш оторизирани приложения с достъп до акаунта ти.';

  @override
  String get authorizedAppsLoadError =>
      'Неуспешно зареждане на оторизирани приложения';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Упълномощен на $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Разрешения, предоставени';

  @override
  String get authorizedAppsRevoke => 'Отмени';

  @override
  String get authorizedAppsRevokeTitle => 'Отнемане на достъп до приложението';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Сигурни ли сте, че искате да отмените достъпа за $appName? Това приложение вече няма да има достъп до вашия акаунт.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Достъп до основната информация в профила ти (потребителско име, аватар и др.)';

  @override
  String get authorizedAppsScopeEmail => 'Преглед на имейл адреса ти';

  @override
  String get authorizedAppsScopeGuilds =>
      'Преглед на общностите, в които членуваш';

  @override
  String get authorizedAppsScopeConnections =>
      'Преглед на свързаните ти акаунти';

  @override
  String get authorizedAppsScopeBot =>
      'Добавяне на бот към общност с поисканите разрешения';

  @override
  String get authorizedAppsScopeAdmin =>
      'Достъп до административни крайни точки';

  @override
  String get applicationsTitle => 'Приложения';

  @override
  String get applicationsCreate => 'Създаване на приложение';

  @override
  String get applicationsCreateSubmit => 'Създаване';

  @override
  String get applicationsCreateClaimTooltip =>
      'Заяви акаунта си, за да създаваш приложения.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Прочети документацията ($domain)';
  }

  @override
  String get applicationsLoadError => 'Приложенията не могат да бъдат заредени';

  @override
  String get applicationsLoadErrorDescription =>
      'Провери връзката си и опитай отново.';

  @override
  String get applicationsEmptyTitle => 'Все още няма приложения';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Създай първото си приложение, за да започнеш с $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Създадено на $date';
  }

  @override
  String get applicationsName => 'Име на приложението';

  @override
  String get applicationsNameHint => 'Моето приложение';

  @override
  String get applicationsNameRequired => 'Името на приложението е задължително';

  @override
  String get applicationsBackToList => 'Назад към списъка';

  @override
  String get applicationsDetailLoadError =>
      'Приложението не можа да бъде заредено';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Опитай отново или се върни към списъка с приложения.';

  @override
  String get applicationsId => 'ID на приложението';

  @override
  String get applicationsCopyId => 'Копирай ID';

  @override
  String get applicationsSecretsTitle => 'Тайни и токени';

  @override
  String get applicationsSecretsDescription =>
      'Пази ги на сигурно място. Генерирането на нови ще прекъсне съществуващите интеграции.';

  @override
  String get applicationsClientSecret => 'Клиентска тайна';

  @override
  String get applicationsBotToken => 'Токен на бота';

  @override
  String get applicationsRegenerate => 'Генериране наново';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Да се генерира ли нова клиентска тайна?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Да се генерира ли нов токен за бота?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Генерирането на нова тайна ще направи текущата невалидна. Актуализирай всеки код, който използва старата стойност.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Генерирането на нов токен ще направи текущия невалиден. Актуализирай всеки код, който използва старата стойност.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Клиентската тайна е генерирана наново. Актуализирай всеки код, който използва старата тайна.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Токенът на бота е генериран наново. Актуализирай всеки код, който използва стария токен.';

  @override
  String get applicationsRegenerateFailed =>
      'Неуспешно повторно генериране на секретния ключ';

  @override
  String get applicationsInfoTitle => 'Информация за приложението';

  @override
  String get applicationsInfoDescription =>
      'Основни настройки и разрешени URI адреси за пренасочване.';

  @override
  String get applicationsPublicBot => 'Публичен бот';

  @override
  String get applicationsPublicBotDescription =>
      'Позволява на всеки да кани този бот в своите общности.';

  @override
  String get applicationsRequireCodeGrant =>
      'Изискване на предоставяне на OAuth2 код';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Изисква URI за пренасочване и код за оторизация при покана на този бот.';

  @override
  String get applicationsRedirectUris => 'URI адреси за пренасочване';

  @override
  String get applicationsAddRedirect => 'Добавяне на пренасочване';

  @override
  String get applicationsDeleteRedirect => 'Изтриване на URI за пренасочване';

  @override
  String get applicationsBotProfileTitle => 'Профил на бота';

  @override
  String get applicationsBotProfileDescription =>
      'Аватар, таг и подробен профил за твоя бот.';

  @override
  String get applicationsBotAvatar => 'Аватар на бота';

  @override
  String get applicationsUsernameRequired => 'Изисква се потребителско име';

  @override
  String get applicationsUsernameTooLong =>
      'Потребителското име трябва да е до 32 знака';

  @override
  String get applicationsUsernameInvalid =>
      'Потребителското име може да съдържа само букви, цифри и долни черти';

  @override
  String get applicationsBotUsername => 'Потребителско име на бота';

  @override
  String get applicationsDiscriminator => 'Дискриминатор';

  @override
  String get applicationsBotBio => 'Биография на бота';

  @override
  String get applicationsBotBioHint =>
      'Полезен бот, който прави невероятни неща!';

  @override
  String get applicationsNoBotBanner => 'Няма банер на бота';

  @override
  String get applicationsFriendlyBot => 'Приятелски бот';

  @override
  String get applicationsFriendlyBotDescription =>
      'Позволява на потребителите да изпращат на този бот покани за приятелство, които се одобряват ръчно.';

  @override
  String get applicationsManualFriendApproval =>
      'Изискване на ръчно одобрение за приятелство';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Поканите за приятелство към този бот изискват ръчно одобрение.';

  @override
  String get applicationsOauthBuilderTitle => 'Конструктор на OAuth2 URL';

  @override
  String get applicationsOauthBuilderDescription =>
      'Създайте URL адрес за оторизация с обхвати и разрешения.';

  @override
  String get applicationsScopes => 'Обхвати';

  @override
  String get applicationsRedirectUri => 'URI за пренасочване';

  @override
  String get applicationsSelectRedirectUri => 'Избери URI за пренасочване';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI за пренасочване е задължителен, защото този бот изисква предоставяне на OAuth2 код.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Изисква се URI за пренасочване, когато не се използва само обхватът на бота.';

  @override
  String get applicationsBotPermissions => 'Разрешения за бота';

  @override
  String get applicationsAuthorizeUrl => 'URL за оторизация';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Избери обхвати (и URI за пренасочване, ако е необходимо)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Копирай URL адреса за оторизация';

  @override
  String get applicationsCopiedUrl => 'URL адресът е копиран в клипборда';

  @override
  String get applicationsDangerTitle => 'Опасна зона';

  @override
  String get applicationsDangerSubtitle =>
      'Това действие не може да бъде отменено. Премахването на приложението изтрива и неговия бот.';

  @override
  String get applicationsDangerHelper =>
      'След изтриване приложението и идентификационните му данни се премахват за постоянно.';

  @override
  String get applicationsDelete => 'Изтриване на приложението';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Наистина ли искате да изтриете $name? Това действие не може да бъде отменено. Всички свързани данни, включително потребителят на бота, ще бъдат изтрити завинаги.';
  }

  @override
  String get applicationsDeleteFailed => 'Приложението не можа да бъде изтрито';

  @override
  String get applicationsUpdated => 'Приложението е актуализирано успешно';

  @override
  String get applicationsNoChanges => 'Няма промени за запазване';

  @override
  String get applicationsSearchBots => 'Приложения и ботове';

  @override
  String get applicationsSearchBotsDescription =>
      'Създаване и управление на приложения и ботове за акаунта ти';

  @override
  String get applicationsSearchInfoDescription =>
      'Редактиране на основни данни за приложението и URI адреси за пренасочване';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Редактиране на аватара, тага, биографията и банера на бота, както и поведението при покани за приятелство';

  @override
  String get applicationsSearchOauthDescription =>
      'Създаване на URL адрес за оторизация с обхвати, пренасочвания и разрешения за ботове';

  @override
  String get applicationsSearchSecretsDescription =>
      'Преглед и повторно генериране на клиентски тайни и токени на ботове';

  @override
  String get applicationsSearchBotsKeyword => 'Ботове';

  @override
  String get applicationsSearchDocumentation => 'Документация';

  @override
  String get blockedUsersTitle => 'Блокирани потребители';

  @override
  String get blockedUsersDescription =>
      'Блокираните потребители не могат да ти изпращат покани за приятелство или директни съобщения.';

  @override
  String get blockedUsersEmptyTitle => 'Няма блокирани потребители';

  @override
  String get blockedUsersEmptyDescription =>
      'Все още нямаш блокирани потребители.';

  @override
  String get blockedUsersLoadError =>
      'Неуспешно зареждане на блокирани потребители';

  @override
  String get blockedUsersUnblock => 'Отблокиране';

  @override
  String get blockedUsersUnblockTitle => 'Отблокиране на потребител';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Сигурни ли сте, че искате да премахнете $username от блокираните потребители?';
  }

  @override
  String get blockedUsersCopyTag => 'Копирай потребителското име';

  @override
  String get blockedUsersCopyId => 'Копирай ID на потребителя';

  @override
  String get userProfileLoadError => 'Не успяхме да заредим профила';

  @override
  String get userProfileLoading => 'Зареждане на профил';

  @override
  String get userProfileRetry => 'Опитай отново';

  @override
  String get userProfileMessage => 'Изпрати съобщение';

  @override
  String get userProfileVoiceCall => 'Гласово повикване';

  @override
  String get userProfileVideoCall => 'Видеообаждане';

  @override
  String get userProfileEditProfile => 'Редактиране на профил';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Екип на $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Екип на общността на $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Партньор на $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Ловец на бъгове в $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Абонат на $premiumProductFullName от $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return 'Визионер на $productName';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return '$productName Визионер от $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID на визионер #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Общи приятели ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Общи общности ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Общи приятели';

  @override
  String get userProfileMutualCommunitiesTitle => 'Общи общности';

  @override
  String get userProfileNoMutualFriends => 'Няма намерени общи приятели.';

  @override
  String get userProfileNoMutualCommunities => 'Няма намерени общи общности.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Прякор: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Отваряне на DM';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Блокирахте $username. Няма да можете да изпращате съобщения, освен ако не го отблокирате.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Отблокиране';

  @override
  String get userProfileOpenDm => 'Отваряне на DM';

  @override
  String get userProfileNoteTitle => 'Бележка';

  @override
  String get userProfileNoteVisibility => '(видимо само за теб)';

  @override
  String get userProfileNoteSave => 'Запазване';

  @override
  String get userProfileNoteDelete => 'Изтриване';

  @override
  String get userProfileMemberSince => 'Член от';

  @override
  String get userProfileAboutMe => 'За мен';

  @override
  String get userProfileRoles => 'Роли';

  @override
  String get memberRoleAdd => 'Добавяне на роля';

  @override
  String memberRoleRemove(String roleName) {
    return 'Премахване на роля $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Този потребител няма роли в тази общност.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Все още няма роли. Добави роли в $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Няма налични роли';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'В момента няма роли за назначаване в тази общност, но можете да създадете нова роля в $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Настройки на общността';

  @override
  String get guildSettingsRolesTab => 'Роли';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Местно време';

  @override
  String get profileLocalTimeSettingsTitle => 'Местно време в профила';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Задай часовата си зона веднъж, за да може $productName да поддържа разликата ти от UTC актуална при смяна на лятното часово време. Другите хора виждат само разликата ти от UTC, а не точния идентификатор на часовата ти зона.';
  }

  @override
  String get profileLocalTimeEditButton =>
      'Редактиране на местно време в профила';

  @override
  String get profileLocalTimeTimezoneLabel => 'Часова зона';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Избери часовата зона, която $productName използва, за да изчисли отместването ти от UTC за локалното време в профила.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Търсене на часови зони';

  @override
  String get profileLocalTimeNotSet => 'Не е зададено';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Другите потребители могат да виждат само текущото ти UTC отместване, когато избереш да споделяш локалното време в профила си. Те не виждат точния идентификатор на часовата ти зона, като например $timezoneIdentifierExample. $productName съхранява този идентификатор само за да може отместването автоматично да се актуализира при промяна на лятното часово време.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Всеки';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Позволява на всеки, който може да вижда пълния ти профил, да вижда местното ти време';

  @override
  String get profileLocalTimePrivacyFriends => 'Приятели';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Позволява на приятелите ти да виждат местното ти време';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Членове на общността';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Позволява на членовете на общностите, в които си, да виждат местното ти време';

  @override
  String get userProfileSameTimeAsYou => 'В същия часови пояс като теб';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration напред спрямо теб';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration назад спрямо теб';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '$hours час',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минути',
      one: '$minutes минута',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '$hours час',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минути',
      one: '$minutes минута',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Копирай потребителското име';

  @override
  String get userProfileCopyUserId => 'Копирай ID на потребителя';

  @override
  String get userProfileViewMainProfile => 'Преглед на основния профил';

  @override
  String get userProfileViewCommunityProfile =>
      'Преглед на профила в общността';

  @override
  String get userProfileBlockUser => 'Блокиране на потребител';

  @override
  String get userProfileUnblockUser => 'Отблокиране на потребител';

  @override
  String get userProfileRemoveFriend => 'Премахване от приятели';

  @override
  String get userProfileBlockConfirmTitle => 'Блокиране на потребител';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да блокирате $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Отблокиране на потребител';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да премахнете $username от черния списък?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Премахване от приятели';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да премахнете $username като приятел?';
  }

  @override
  String get userProfileFailedSaveNote => 'Неуспешно запазване на бележката';

  @override
  String get userProfileChangeNickname => 'Промяна на прякор';

  @override
  String get userProfileKick => 'Изгонване';

  @override
  String get userProfileBan => 'Забраняване';

  @override
  String get userProfileTimeout => 'Време за изчакване';

  @override
  String get userProfileRemoveTimeout => 'Премахване на времето за изчакване';

  @override
  String get userProfileTransferOwnership => 'Прехвърляне на собствеността';

  @override
  String get userProfileReportMessage => 'Докладване на съобщение';

  @override
  String get userProfileReportUserProfile => 'Докладване на профил';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Изгонване на $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Сигурни ли сте, че искате да изгоните $username? Той/тя може да се присъедини отново с нова покана.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Премахване на забрана?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Премахването на забраната ще позволи на $username отново да изпраща съобщения, да реагира и да се присъединява към гласови канали.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Прехвърляне на собствеността?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Прехвърляне на собствеността на тази общност на $username? Това е необратимо и ще загубите всички права на собственик.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Забрани $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Продължителност на забраната';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Персонализирана продължителност (секунди)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Всяка стойност от $min до $max секунди';
  }

  @override
  String get userProfileBanDeleteHistoryLabel =>
      'Изтриване на историята на съобщенията';

  @override
  String get userProfileBanDeleteNone => 'Не изтривай нищо';

  @override
  String get userProfileBanDelete24h => 'Последните 24 часа';

  @override
  String get userProfileBanDelete7d => 'Последните 7 дни';

  @override
  String get userProfileBanReasonLabel => 'Причина (по избор)';

  @override
  String get userProfileBanReasonHint => 'Въведи причина за забраната';

  @override
  String get userProfileBanSubmit => 'Забрани член';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Временно блокиране на $username';
  }

  @override
  String get userProfileTimeoutDurationLabel =>
      'Продължителност на времето за изчакване';

  @override
  String get userProfileTimeoutSubmit => 'Временно отстраняване на член';

  @override
  String get userProfileNicknameLabel => 'Прякор';

  @override
  String get userProfileNicknameHint => 'Въведете прякор';

  @override
  String get userProfileNicknameSave => 'Запазване';

  @override
  String userProfileKickSuccess(String username) {
    return 'Изритаxме $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Забранен $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Забраних достъпа на $username';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Премахнах времето за изчакване за $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Прякорът е актуализиран';

  @override
  String get userProfileTransferSuccess => 'Собствеността е прехвърлена';

  @override
  String get durationPermanent => 'Постоянно';

  @override
  String get duration60Seconds => '60 секунди';

  @override
  String get duration5Minutes => '5 минути';

  @override
  String get duration10Minutes => '10 минути';

  @override
  String get duration1Hour => '1 час';

  @override
  String get duration12Hours => '12 часа';

  @override
  String get duration1Day => '1 ден';

  @override
  String get duration3Days => '3 дни';

  @override
  String get duration5Days => '5 дни';

  @override
  String get duration1Week => '1 седмица';

  @override
  String get duration2Weeks => '2 седмици';

  @override
  String get duration1Month => '1 месец';

  @override
  String get durationCustom => 'По избор…';

  @override
  String typingIndicatorOne(String name) {
    return '$name пише...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 и $name2 пишат...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 и $name3 пишат...';
  }

  @override
  String get typingIndicatorMultiple => 'Няколко души пишат...';

  @override
  String get typingIndicatorHandful => 'Няколко души пишат...';

  @override
  String get typingIndicatorSymphony => 'Някой пише...';

  @override
  String get typingIndicatorFiesta => 'Тук е пълна фиеста от писане';

  @override
  String get typingIndicatorApocalypse => 'Леле, настава апокалипсис от писане';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Радваме се, че си тук, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Добре дошли, $username! Чувствай се като у дома си.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Здравей, $username! Радваме се, че си тук.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Здравей, $username! Включи се, когато ти е удобно.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Здравей, $username, радваме се да те видим тук!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Здравей, $username! Надяваме се да ти хареса тук.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Здравей, $username! Радваме се, че си при нас.';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Радваме се, че се присъедини, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Заповядай, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Добре дошли, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Добре дошли, $username! Радваме се, че си тук.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Добре дошли, $username! Надяваме се да ти хареса тук.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Добре дошли, $username! Следващият ти разговор започва тук.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Добре дошли, $username. Радваме се, че си при нас.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Приятно ни е да те видим, $username! Заповядай.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Вече си тук, $username! Радваме се, че си с нас.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Пристигна, $username! Да започваме.';
  }

  @override
  String get relativeTimeShortNow => 'сега';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мин.',
      one: '$count мин.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ч.',
      one: '$count ч.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countд',
      one: '$countд',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мес.',
      one: '$count мес.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count г.',
      one: '$count г.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Моите устройства';

  @override
  String get linkedDevicesDescription =>
      'Вижте всички устройства, които в момента са влезли в профила ви. Отменете всички сесии, които не разпознавате.';

  @override
  String get linkedDevicesCurrentDevice => 'Текущо устройство';

  @override
  String get linkedDevicesOtherDevices => 'Други устройства';

  @override
  String get linkedDevicesEnterSelection => 'Влез в режим на избор';

  @override
  String get linkedDevicesExitSelection => 'Изход от режим на избор';

  @override
  String get linkedDevicesSelectAll => 'Избери всичко';

  @override
  String get linkedDevicesClearSelection => 'Изчистване на избора';

  @override
  String get linkedDevicesRevokeTooltip =>
      'Отнемане на достъпа на устройството';

  @override
  String get linkedDevicesSignOutAll => 'Излизане от всички други устройства';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изход от $count устройства',
      one: 'Изход от $count устройство',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изход от $count устройства',
      one: 'Изход от $count устройство',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Излизане от всички други устройства';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Това ще излезе от избраните устройства от профила ви. Ще трябва да влезете отново на тези устройства.',
      one:
          'Това ще излезе от избраното устройство от профила ви. Ще трябва да влезете отново на това устройство.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Това ще изтрие данните за вход от избраните устройства. Ще трябва да влезете отново на тези устройства.';

  @override
  String get linkedDevicesSignOutConfirm => 'Продължи';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Ще трябва да влезете отново на всички излезли устройства';

  @override
  String get linkedDevicesLoadErrorTitle => 'Мрежова грешка';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Имаме проблем с връзката към пространствено-времевия континуум. Моля, проверете връзката си и опитайте отново.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Устройствата са отнети',
      one: 'Устройството е отнето',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Не успяхме да излезем. Опитайте отново.';

  @override
  String get linkedDevicesUnknownOs => 'Неизвестна ОС';

  @override
  String get linkedDevicesUnknownPlatform => 'Неизвестна платформа';

  @override
  String get linkedDevicesViewDetails => 'Преглед на подробности';

  @override
  String get linkedDevicesDetailsTitle => 'Подробности за устройството';

  @override
  String get linkedDevicesDetailsDevice => 'Устройство';

  @override
  String get linkedDevicesDetailsClient => 'Клиент';

  @override
  String get linkedDevicesDetailsLocation => 'Местоположение';

  @override
  String get linkedDevicesDetailsIp => 'IP адрес';

  @override
  String get linkedDevicesDetailsLastUsed => 'Последно използван';

  @override
  String get linkedDevicesCurrentSession => 'Текуща сесия';

  @override
  String get linkedDevicesUnknown => 'Неизвестен';

  @override
  String slowmodeLabel(String duration) {
    return '$duration бавен режим';
  }

  @override
  String get slowmodeTooltipActive =>
      'Вие сте в режим на забавяне. Моля, изчакайте, преди да изпратите друго съобщение.';

  @override
  String get slowmodeTooltipImmune =>
      'Бавният режим е включен, но вие сте имунизирани.';

  @override
  String get slowmodeStatusEnabled => 'Бавният режим е включен';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Бавният режим е активен ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Бавният режим е зададен на $durationLabel, но за теб не важи.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Бавният режим е зададен на $durationLabel. Изчакай, преди да изпратиш друго съобщение.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Бавният режим е зададен на $durationLabel за този канал.';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Не можеш да изпращаш съобщения в този канал.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Системни съобщения от екипа на $productName. Тук не можеш да отговаряш.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Изпращането на съобщения е временно спряно в тази общност.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Наложено ти е време за изчакване. Съобщенията, реакциите и гласовият чат са на пауза, докато то изтече.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Трябва да заявиш акаунта си, за да изпращаш съобщения в тази общност.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Трябва да потвърдиш имейла си, за да изпращаш съобщения в тази общност.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Акаунтът ти е твърде нов, за да изпращаш съобщения в тази общност.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Не си член на тази общност достатъчно дълго, за да изпращаш съобщения.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Потвърди имейла';

  @override
  String get accountLimitedNotice =>
      'Изпращането на съобщения от акаунта ти е на пауза. Погледни имейла си: остава само една бърза стъпка, за да продължиш.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'SMS-ът ми не пристигна';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Пиши на $supportEmail и човек от екипа ще провери акаунта ти. Можеш и да отговориш на имейла, който ти изпратихме.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Държавата, в която се намираш';

  @override
  String get messagingPausedHelpCopyDetails => 'Копирай данните';

  @override
  String get messagingPausedHelpEmailSupport => 'Пиши на поддръжката';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID на акаунта: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Потребителско име: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Акаунтът е създаден: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Държава: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Тези файлове са твърде големи, за да бъдат изпратени заедно';

  @override
  String get chatAttachmentDropToUpload => 'Пуснете файлове за качване';

  @override
  String get chatAttachmentDropToSend =>
      'Пусни файловете, за да ги изпратиш сега';

  @override
  String get voiceMessageTitle => 'Гласово съобщение';

  @override
  String get voiceMessageHoldHint =>
      'Задръжте, за да запишете. Плъзнете към кошчето, за да изтриете, плъзнете нагоре, за да заключите, или пуснете, за да изпратите.';

  @override
  String get voiceMessageDiscard => 'Отхвърляне на гласовото съобщение';

  @override
  String get voiceMessageSend => 'Изпращане на гласово съобщение';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Не може да се започне запис. Разреши достъпа до микрофона.';

  @override
  String get voiceMessageMicInUse =>
      'Напуснете гласовото повикване, за да запишете гласово съобщение.';

  @override
  String get voiceMessageRecordingFailed =>
      'Записът не бе успешен. Опитай отново.';

  @override
  String get voiceMessageSendFailed =>
      'Гласовото съобщение не може да бъде изпратено. Опитай отново.';

  @override
  String get voiceMessagePlay => 'Пусни';

  @override
  String get voiceMessagePause => 'Пауза';

  @override
  String get voiceMessageSeekForward => 'Пренавий напред';

  @override
  String get voiceMessageSeekBackward => 'Пренавиване назад';

  @override
  String get chatAttachmentEditTitle => 'Редактиране на прикачен файл';

  @override
  String get chatAttachmentFilenameLabel => 'Име на файла';

  @override
  String get chatAttachmentDescriptionLabel => 'Описание';

  @override
  String get chatAttachmentDescriptionHint =>
      'Незадължителен алтернативен текст';

  @override
  String get chatAttachmentSpoilerLabel => 'Маркирай като спойлер';

  @override
  String get chatAttachmentRemove => 'Премахване на прикачен файл';

  @override
  String get chatAttachmentDownload => 'Изтегляне';

  @override
  String get chatAttachmentDownloadedToast => 'Запазено в снимки';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Не успях да изтегля прикачения файл';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName се нуждае от достъп до библиотеката ти със снимки, за да запази този прикачен файл.';
  }

  @override
  String get chatAttachmentExpiredTooltip =>
      'Срокът на прикачения файл е изтекъл';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Разгъни ($count реда)',
      one: 'Разгъни ($count ред)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скрий ($count реда)',
      one: 'Скрий ($count ред)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Разгъни ($count реда)',
      one: 'Разгъни ($count ред)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Свий ($count реда)',
      one: 'Свий ($count ред)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (остават $count реда)',
      one: '... (остава $count ред)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (остават $count реда)',
      one: '... (остава $count ред)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Преглед на целия файл';

  @override
  String get chatTextualPreviewChangeLanguage => 'Смяна на езика';

  @override
  String get chatTextualPreviewSearchLanguage => 'Търсене на език…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Синтактично оцветяване';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Няма намерени резултати';

  @override
  String get chatTextualPreviewMoreOptions => 'Още опции';

  @override
  String get chatTextualPreviewWrapText => 'Пренасяне на текст';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Файлът е твърде голям за вграден преглед (лимит $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Прегледът не може да бъде зареден.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Обикновен текст';

  @override
  String get chatTextualPreviewCopy => 'Копирай';

  @override
  String get chatAttachmentSourceGallery => 'Галерия';

  @override
  String get chatAttachmentSourceCamera => 'Камера';

  @override
  String get chatAttachmentSourceBrowse => 'Преглед на файлове';

  @override
  String get chatAttachmentSpoiler => 'Спойлер';

  @override
  String get chatMediaSpoilerOverlayLabel => 'СПОЙЛЕР';

  @override
  String get chatMediaSpoilerRevealLabel => 'Покажи спойлера';

  @override
  String get matureMediaRevealButton => 'Покажи';

  @override
  String get matureMediaRevealLabel => 'Покажи чувствителната медия';

  @override
  String get matureMediaAppLockedLabel =>
      'Чувствителната медия е скрита на iPhone и iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Чувствителната медия е скрита за акаунта ти.';

  @override
  String get matureContentTitle => 'Съдържание за възрастни';

  @override
  String get matureCommunityTitle => 'Общност за възрастни';

  @override
  String get matureCategoryTitle => 'Категория за възрастни';

  @override
  String get matureChannelTitle => 'Канал за възрастни';

  @override
  String get communityContentWarningTitle =>
      'Предупреждение за съдържание в общността';

  @override
  String get categoryContentWarningTitle =>
      'Предупреждение за съдържанието на категорията';

  @override
  String get channelContentWarningTitle =>
      'Предупреждение за съдържанието на канала';

  @override
  String get defaultContentWarningBody => 'Тук има чувствително съдържание.';

  @override
  String get matureCommunityBody =>
      'Тази общност е маркирана за съдържание за възрастни и може да съдържа материали, които може да са неподходящи за някои потребители.';

  @override
  String get matureCategoryBody =>
      'Тази категория е маркирана за съдържание за възрастни и може да съдържа материали, които може да са неподходящи за някои потребители.';

  @override
  String get matureChannelBody =>
      'Този канал е маркиран за съдържание за възрастни и може да съдържа материали, които може да са неподходящи за някои потребители.';

  @override
  String get matureVoiceChannelBody =>
      'Този гласов канал е маркиран за съдържание за възрастни и може да съдържа материали, които може да са неподходящи за някои потребители.';

  @override
  String get matureLinkChannelBody =>
      'Този канал с линкове е маркиран за съдържание за възрастни и може да отваря материали, които може да са неподходящи за някои потребители.';

  @override
  String get matureCommunityUnavailableBody =>
      'Тази общност за възрастни не е достъпна за акаунта ти.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Тази категория за възрастни не е достъпна за акаунта ти.';

  @override
  String get matureChannelUnavailableBody =>
      'Този канал за възрастни не е достъпен за акаунта ти.';

  @override
  String get matureContentAppLockedBody =>
      'Съдържанието 18+ е изключено на iPhone и iPad. За да виждаш тук общности и канали, маркирани с 18+, отвори Fluxer в уеб версията или в настолното приложение, отиди в „Поверителност“ в настройките си и включи „Разрешаване на съдържание 18+ на iPhone и iPad“.';

  @override
  String get matureContentRegionLockedBody =>
      'Поради законите за съдържание за възрастни там, където се намираш, съдържанието за възрастни не е достъпно оттук.';

  @override
  String get matureMessageHiddenPreview => 'Съобщение в канал 18+';

  @override
  String get ageRangeUnderMinimumTitle => 'Fluxer не е достъпен за този акаунт';

  @override
  String get ageRangeUnderMinimumBody =>
      'Възрастовият диапазон, споделен от твоя Apple Account, е под 13 години. Fluxer е само за хора на 13 и повече години.';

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
  String get matureContentProceedButton => 'Продължи';

  @override
  String get matureContentUnderstandButton => 'Разбрах';

  @override
  String get matureContentOpenLinkButton => 'Отваряне на линка';

  @override
  String get sensitiveContentFriendDmLabel => 'Директни съобщения от приятели';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Директни съобщения от други потребители';

  @override
  String get sensitiveContentGuildLabel => 'Съобщения в канали на общности';

  @override
  String get sensitiveContentFilterShow => 'Показване';

  @override
  String get sensitiveContentFilterBlur => 'Размазване';

  @override
  String get sensitiveContentFilterBlock => 'Блокиране';

  @override
  String get sensitiveContentResetButton => 'Нулиране';

  @override
  String get sensitiveContentSaveButton => 'Запазване';

  @override
  String get sensitiveContentAppLockedHint =>
      'За да избереш „Показване“ тук, отвори Fluxer в уеб версията или в настолното приложение, отиди в „Поверителност“ в настройките си и включи „Разрешаване на съдържание 18+ на iPhone и iPad“.';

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
      other: '$count файла',
      one: '$count файл',
    );
    return 'Качване на $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Изтича на $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Изтича между $start и $end';
  }

  @override
  String get connectionsTitle => 'Връзки';

  @override
  String connectionsDescription(String productName) {
    return 'Свържете външни акаунти и домейни към вашия профил в $productName. Потвърдените връзки ще бъдат показани в профила ви, за да ги виждат другите.';
  }

  @override
  String get connectionsEmptyTitle => 'Все още няма връзки';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Свържете своя Bluesky акаунт или потвърдете собствеността на домейн, за да ги покажете в профила си.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Потвърдете собствеността на домейна, за да го покажете в профила си.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Домейн';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Добавяне на връзка към Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Добавяне на връзка с домейн';

  @override
  String get connectionEdit => 'Редактиране';

  @override
  String get connectionRemove => 'Премахване';

  @override
  String get connectionVerifiedLabel => 'Тази връзка е потвърдена.';

  @override
  String get connectionUnverifiedLabel => 'Тази връзка не е потвърдена.';

  @override
  String get connectionAddTitle => 'Добавяне на връзка';

  @override
  String get connectionTypeLabel => 'Тип връзка';

  @override
  String get connectionHandleLabel => 'Потребителско име';

  @override
  String get connectionDomainLabel => 'Домейн';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Вече имаш тази връзка.';

  @override
  String get connectionConnectBluesky => 'Свързване с Bluesky';

  @override
  String get connectionContinue => 'Продължи';

  @override
  String get connectionVerifyTitle => 'Потвърждаване на връзка';

  @override
  String get connectionVerifyInstructions =>
      'Използвайте записа по-долу, за да докажете собствеността върху домейна.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT запис';

  @override
  String get connectionDnsHostLabel => 'Хост';

  @override
  String get connectionDnsValueLabel => 'Стойност';

  @override
  String get connectionCopyHost => 'Копирай хоста';

  @override
  String get connectionCopyValue => 'Копирай стойността';

  @override
  String get connectionCopied => 'Копирано!';

  @override
  String get connectionTokenFileTitle => 'Предоставяне на файла с токена';

  @override
  String get connectionTokenFileDescription =>
      'Изтеглете **fluxer-verification** и го поставете във вашата папка **.well-known**, за да можем да потвърдим домейна.';

  @override
  String get connectionTokenFileDownload => 'Изтегляне на fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Файлът съдържа токена за проверка, който ще извлечем от **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle =>
      'Запазване на fluxer-verification';

  @override
  String get connectionVerifyButton => 'Потвърди';

  @override
  String get connectionBack => 'Назад';

  @override
  String get connectionEditTitle => 'Редактиране на връзка';

  @override
  String get connectionEditDescription =>
      'Избери кой да вижда тази връзка в профила ти.';

  @override
  String get connectionVisibilityEveryone => 'Всеки';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Позволява на всеки да вижда тази връзка в профила ти';

  @override
  String get connectionVisibilityFriends => 'Приятели';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Позволява на приятелите ти да виждат тази връзка';

  @override
  String get connectionVisibilityCommunityMembers => 'Членове на общността';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Позволява на членовете на общностите, в които си, да виждат тази връзка';

  @override
  String get connectionRemoveTitle => 'Премахване на връзка';

  @override
  String get connectionRemoveDescription =>
      'Сигурни ли сте, че искате да премахнете тази връзка? Тази операция не може да бъде отменена.';

  @override
  String get connectionRemoveConfirm => 'Премахване';

  @override
  String get connectionsLoadError => 'Неуспешно зареждане на връзките';

  @override
  String get connectionsReorderError => 'Неуспешно обновяване на реда';

  @override
  String get connectionInitiateFailed =>
      'Не успях да стартирам проверката. Опитайте отново.';

  @override
  String get connectionVerifyFailed =>
      'Не успяхме да потвърдим. Проверете DNS записа си и опитайте отново.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Не успяхме да стартираме оторизацията за Bluesky.';

  @override
  String get connectionUpdateFailed => 'Не успях да обновя връзката';

  @override
  String get connectionRemoveFailed => 'Не успях да премахна връзката';

  @override
  String get connectionTokenSavedToast => 'Fluxer-верификацията е запазена';

  @override
  String get connectionTokenSaveFailedToast => 'Не успях да запазя файла';

  @override
  String get connectionEnterHandle => 'Въведете Bluesky потребителско име.';

  @override
  String get connectionEnterDomain => 'Въведете домейн.';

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
  String get lookAndFeelThemeSectionTitle => 'Тема';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Изберете между системен, тъмен, въглищен или светъл изглед.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Висок динамичен обхват';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Управлявай как се показват HDR изображенията на монитори с поддръжка на HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Пълен динамичен обхват';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Показване на HDR изображения с пълна яркост и цветови диапазон.';

  @override
  String get lookAndFeelHdrStandardName => 'Стандартен обхват';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Преобразуване на HDR изображения в стандартен диапазон, намалявайки пиковата яркост.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Режим на дисплея с висок динамичен обхват';

  @override
  String get lookAndFeelThemeDark => 'Тъмна тема';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Тъмна (наследена) тема';

  @override
  String get lookAndFeelThemeCoal => 'Въгленова тема';

  @override
  String get lookAndFeelThemeLight => 'Светла тема';

  @override
  String get lookAndFeelThemeSystem => 'Системна тема';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Синхронизиране на темата между устройствата';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Когато е включено, промените в темата ще се синхронизират с всички ваши устройства. Когато е изключено, това устройство ще използва собствената си настройка за тема.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Системната тема автоматично деактивира синхронизацията, за да следи предпочитанията на вашата система на това устройство.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Не успяхме да синхронизираме темата с вашия акаунт. Моля, опитайте отново.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Цветове на темата';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Персонализирай отделните цветове на темата за това устройство.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Редактиране: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Синхронизиране с Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Използване на цветовете от Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Когато е включено, промените в цветовете от Theme Studio на компютъра се прилагат и на това устройство. Когато е изключено, това устройство запазва собствените си цветове.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Изпращане на промените в цветовете към Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Когато е включено, цветовете, които промениш тук, се синхронизират с Theme Studio на другите ти устройства. Когато е изключено, Theme Studio на компютъра запазва собствените си цветове.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Промените в цветовете от Theme Studio на компютъра няма да се прилагат на това устройство.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Основни цветове';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Ако имаш зададен тапет на чата, няма да виждаш този цвят.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Нулиране на всички цветове за $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Нулиране на цветовете на темата?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Това премахва персонализираните ти цветове за $mode на това устройство.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Марка и бутони';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Чат и съобщения';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Странични ленти и навигация';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Текст';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Заглавни ленти';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Състояние';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Вграждания и споменавания';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Акценти и предупреждения';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Повърхности и контроли';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Мащабиране на шрифта в чата';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Настрой размера на шрифта в чата.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Размер на шрифта в чата';

  @override
  String get lookAndFeelAppZoomTitle => 'Мащаб на приложението';

  @override
  String get lookAndFeelAppZoomDescription => 'Настрой мащаба на приложението.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Тапет на чата';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Изберете фон за чата. Той ще остане на това устройство.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Тази настройка остава на това устройство';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Тапетът за чат е запазен само на това устройство и не се синхронизира с други устройства.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'По подразбиране';

  @override
  String get lookAndFeelChatWallpaperCustomLabel =>
      'Персонализирано изображение';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Звездно поле';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Цвят $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Градиент $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Затъмняване на тапета';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Не можехме да зададем това изображение като тапет.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Съобщения';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Избери как да се показват съобщенията в чат каналите.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Разстояние между групи съобщения';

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
      'Режим на показване на съобщенията';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Удобен';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Просторно оформление с ясно визуално разделение между съобщенията.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Сбит';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Максимизира видимите съобщения с минимално разстояние.';

  @override
  String get lookAndFeelHideUserAvatarsLabel =>
      'Скрий аватарите на потребителите';

  @override
  String get lookAndFeelInterfaceTitle => 'Интерфейс';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Персонализиране на елементи и поведение на интерфейса.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Индикатори за писане в списъка с канали';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Изберете как да се показват индикаторите за писане в списъка с канали, когато някой пише в канал.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Индикатор за писане + аватари';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Показване на индикатор за писане с аватари на потребители в списъка с канали';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Само индикатор за писане';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Показване само на индикатора за писане без аватари';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Скрито';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Без индикатори за писане в списъка с канали';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Показване на писане в избрания канал';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Когато е изключено (по подразбиране), индикаторите за писане няма да се показват в канала, който в момента преглеждате.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'общи';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Подсказки за клавиатурата';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Контролирайте дали подсказките за клавишни комбинации се показват в подсказки.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Скрий подсказките за клавиатурата в подсказките';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Когато е включено, значките за преки пътища се скриват в изскачащи подсказки.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Лента на сървъра';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Настройте как страничната лента на сървъра показва директни съобщения.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count общности временно не са достъпни поради неизправност на флукс кондензатора.',
      one:
          '$count общност временно не е достъпна поради неизправност на флукс кондензатора.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Общността е временно недостъпна';

  @override
  String get guildUnavailableDescription =>
      'Нещо се обърка. Работим по въпроса.';

  @override
  String get guildNotFoundTitle => 'Това не е общността, която търсиш.';

  @override
  String get guildNotFoundDescription =>
      'Общността, която търсиш, може да е изтрита или да нямаш достъп до нея.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Общността $communityName в момента е достъпна само за служители на $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'временно недостъпно';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Свий лични съобщения във папка';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Когато е активирано, непрочетените лични съобщения в страничната лента на сървъра се свиват в папка върху бутона $productName. Кликнете върху бутона $productName, докато сте на страницата за лични съобщения, за да разширите или свиете папката.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Отваряне на общностите в последния канал';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Докосването на общност те отвежда директно в последния канал, който си разглеждал там. Плъзни надясно, за да видиш списъка ѝ с канали.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Списък с канали';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Управлявай как се държи индикаторът за непрочетени при заглушените канали в списъците с канали.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Показване на индикатор за непрочетени съобщения в заглушени канали';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Когато е включено, заглушените канали показват бледо индикатор за непрочетени съобщения отляво. Споменаванията все още се показват независимо от тази настройка.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Активни сега';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Контролирайте как се показва \"Активен сега\" в приложението.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Показване на „Активни сега“ на началния екран';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Показвай „Активни сега“ на началния екран, за да виждаш приятелите, активни в гласови канали. Ще виждаш предварителен преглед, контекста на канала, кой вече е там и бърз начин да се присъединиш.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Любими';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Контролирайте видимостта на любимите елементи в цялото приложение.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Включване на любими';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Когато е включено, можете да добавяте канали към любими и те ще се показват в секцията „Любими“. Когато е изключено, всички елементи на потребителския интерфейс, свързани с любими (бутони, елементи от менюто), ще бъдат скрити. Вашите съществуващи любими ще бъдат запазени.';

  @override
  String get favoritesTitle => 'Любими';

  @override
  String get favoritesEmptyTitle => 'Няма добавени в любими';

  @override
  String get favoritesEmptyDescription =>
      'Запазвайте каналите със звездичка от заглавката на чата, за да ги държите тук.';

  @override
  String get favoritesWelcomeTitle => 'Добре дошли в любими';

  @override
  String get favoritesWelcomeDescription =>
      'Твоето лично пространство за бърз достъп до каналите, DM и групите, които харесваш. Натисни звездата на който и да е канал, за да го добавиш тук.';

  @override
  String get favoritesWelcomeTip => 'Не е за теб? Изключи го по всяко време.';

  @override
  String get favoritesDisableButton => 'Изключване на любимите';

  @override
  String get favoritesAddedToast => 'Добавено към любими';

  @override
  String get favoritesRemovedToast => 'Премахнато от любими';

  @override
  String get favoritesHiddenToast => 'Любими скрити';

  @override
  String get favoritesMute => 'Изключване на известията за любими';

  @override
  String get favoritesUnmute => 'Включване на известията за любими';

  @override
  String get favoritesHeaderMenu => 'Меню с любими';

  @override
  String get favoritesCreateCategory => 'Създаване на категория';

  @override
  String get favoritesCategoryNameLabel => 'Име на категорията';

  @override
  String get favoritesHideMutedChannels => 'Скрий заглушените канали';

  @override
  String get favoritesShowMutedChannels => 'Показване на заглушени канали';

  @override
  String get favoritesSetNickname => 'Задай прякор';

  @override
  String get favoritesNicknameLabel => 'Прякор';

  @override
  String get favoritesSaveNickname => 'Запази прякор';

  @override
  String get favoritesMoveToCategory => 'Премести в категория';

  @override
  String get favoritesUncategorized => 'Без категория';

  @override
  String get favoritesOtherCategory => 'Друго';

  @override
  String get favoritesRemoveFromFavorites => 'Премахване от любими';

  @override
  String get favoritesAddToFavorites => 'Добавяне към любими';

  @override
  String get favoritesAddToSavedMedia => 'Добавяне към запазени медии';

  @override
  String get favoritesRemoveFromSavedMedia => 'Премахване от запазените медии';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Добавяне към любимите GIF файлове, запазени по URL адрес';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Премахване от любимите GIF файлове, запазени по URL адрес';

  @override
  String get savedMediaAddTitle => 'Добавяне към запазени медии';

  @override
  String get savedMediaFormNameLabel => 'Име';

  @override
  String get savedMediaFormNameHint => 'Моята страхотна медия';

  @override
  String get savedMediaFormAltTextLabel => 'Алтернативен текст';

  @override
  String get savedMediaFormAltTextHint => 'Опиши медията';

  @override
  String get savedMediaFormTagsLabel => 'Етикети';

  @override
  String get savedMediaFormTagsHint => 'забавно, реакция, работа';

  @override
  String get savedMediaSaveError =>
      'Не може да се актуализира запазеното съдържание.';

  @override
  String get savedMediaNameRequired => 'Името е задължително.';

  @override
  String get savedMediaEdit => 'Редактиране';

  @override
  String get savedMediaEditTitle => 'Редактиране на запазена медия';

  @override
  String get savedMediaDeleteTitle => 'Изтриване на запазена медия';

  @override
  String savedMediaDeleteConfirm(String name) {
    return 'Да премахнем ли „$name“ от запазените ти медии?';
  }

  @override
  String get savedMediaDeleteFailed =>
      'Запазената медия не можа да бъде изтрита.';

  @override
  String get savedMediaSearchHint => 'Търсене в запазени медии';

  @override
  String get savedMediaUnavailableTitle => 'Запазените медии не са налични';

  @override
  String get savedMediaUnavailableBody => 'Опитай отново след малко.';

  @override
  String get savedMediaEmptyTitle => 'Няма запазени медии';

  @override
  String get savedMediaEmptyBody =>
      'Запазвай медии от съобщения, за да ги виждаш тук.';

  @override
  String get savedMediaNoResultsTitle => 'Няма резултати';

  @override
  String get savedMediaNoResultsBody =>
      'Опитай с друга дума за търсене или друг филтър.';

  @override
  String get savedMediaFilterAll => 'Всички';

  @override
  String get savedMediaFilterImages => 'Изображения';

  @override
  String get savedMediaFilterVideos => 'Видеоклипове';

  @override
  String get savedMediaFilterAudio => 'Аудио';

  @override
  String get savedMediaFilterGifs => 'GIF файлове';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'Как да запазим любимите ти GIF файлове?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Можете да запазвате любими GIF файлове като предпочитани само с URL адрес или да ги качвате в запазените си медийни файлове. Изберете това, което най-добре отговаря на начина, по който ги използвате. Можете да го промените по всяко време в Настройки > Разширени > Медия.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'URL-само любими (по подразбиране): синхронизирани на всичките ви устройства, без качване, не се броят към запазените медии. Оригиналните медии може да изчезнат, ако хостът им ги премахне.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Запазени медии: качени, с възможност за тагване, търсене и постоянни, но се броят към лимита ви за запазени медии.';

  @override
  String get gifFavoriteFirstTimeHint => 'Ще попитаме само веднъж.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly =>
      'Използвай само URL (препоръчително)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia => 'Използвай запазени медии';

  @override
  String get favoritesHideConfirmTitle => 'Скрий любимите';

  @override
  String get favoritesHideConfirmDescription =>
      'Това ще скрие всички елементи на потребителския интерфейс, свързани с любими, включително бутони и елементи от менюто. Вашите съществуващи любими ще бъдат запазени и могат да бъдат активирани отново по всяко време от Настройки > Разширени > Външен вид.';

  @override
  String get favoritesDirectMessageSubtitle => 'Директно съобщение';

  @override
  String get messagesMediaDisplayGroupTitle => 'Показване';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Контролирайте как се показват съобщения, медии и друго съдържание.';

  @override
  String get messagesMediaMediaGroupTitle => 'Медия';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Персонализирайте предпочитанията за размер на медиите и бутоните.';

  @override
  String get messagesMediaInputGroupTitle => 'Въвеждане';

  @override
  String get messagesMediaInputGroupDescription =>
      'Персонализирайте настройките за въвеждане на съобщения.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Странична лента';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Настройте как се показва страничната лента на общността.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Скрий заглушените канали по подразбиране';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Автоматично скриване на заглушените канали в страничната лента, когато се присъединявате към нови общности';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Да се скриват ли заглушените канали по подразбиране?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Новите общности, към които се присъединяваш, автоматично ще имат скрити заглушени канали. Искаш ли да приложиш тази настройка и към всичките си съществуващи общности?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Да се спре ли скриването на заглушени канали по подразбиране?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Новите общности, към които се присъединяваш, вече няма да имат автоматично скрити заглушени канали. Искаш ли да показваш заглушените канали и във всичките си съществуващи общности?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Приложи към всички общности';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Показване във всички общности';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Само нови общности';

  @override
  String get messagesMediaDisplaySectionTitle => 'Показване на медия';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Контролирайте как се показват изображения, видеоклипове и други медии. Всички медии се преоразмеряват и конвертират. Изключително големи файлове, които не могат да бъдат компресирани в визуализация, няма да бъдат вградени, независимо от тези настройки.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Когато се публикуват като връзки към чат';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Когато е качено директно във $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Визуализация на линкове';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Контролирайте как се показват визуализациите на уеб връзките в чата';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Показване на вградени елементи и визуализация на линкове към уебсайтове';

  @override
  String get messagesMediaReactionsSectionTitle => 'Реакции';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Настройте реакции с емоджи към съобщенията';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Показване на реакции с емоджита върху съобщенията';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Съдържание със спойлер';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Контролирайте как се показват скрити съобщения';

  @override
  String get messagesMediaSpoilersRadioLabel =>
      'Покажи съдържанието на спойлера';

  @override
  String get messagesMediaSpoilersOnClickName => 'При щракване';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Показване на съдържанието със спойлери при щракване';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'В канали, които модерирам';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Винаги показвай съдържание със спойлер в канали, където имаш разрешението „Управление на съобщения“.';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Винаги';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Винаги показвай съдържанието със спойлери';

  @override
  String get messagesMediaSizeSectionTitle =>
      'Предпочитания за размер на медията';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Персонализирайте максималния размер за показване на вградени и прикачени медийни файлове. По-малките размери заемат по-малко място на екрана, докато по-големите показват повече детайли.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Медия от връзки (вградени)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Качени прикачени файлове';

  @override
  String get messagesMediaSizeCompactName => 'Компактен (400x300)';

  @override
  String get messagesMediaSizeCompactDescription =>
      'По-малък размер на медията';

  @override
  String get messagesMediaSizeComfortableName => 'Удобен (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'По-голям размер на медиите с повече детайли';

  @override
  String get messagesMediaGifsSectionTitle => 'Поведение на GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Контролирайте как GIF файловете се вмъкват в чата';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Автоматично изпращане на GIF файлове при избиране';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Качване от камерата';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Изберете дали снимките и видеоклиповете, направени с камерата в приложението, да се запазват на вашето устройство';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Запазване на устройството';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Автоматично довършване на изрази (автоматично довършване с двоеточие)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Контролирайте какво се появява в автоматичното довършване на изрази, когато пишете двоеточие. Персонализирайте кои предложения се показват, за да отговарят на вашите предпочитания.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Показване на стандартни емоджита в автоматичното довършване на изрази';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Показване на персонализирани емоджита в автоматичното довършване на изрази';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Показване на стикери в автоматичното довършване на изрази';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Показване на запазена медия в автоматичното довършване на изрази';

  @override
  String get accessibilitySaturationTitle => 'Наситеност';

  @override
  String get accessibilityVisualGroupTitle => 'Визуални настройки';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Винаги подчертавай линковете';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Показване на алтернативен текст на изображенията';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Показване на алтернативен текст под изображенията, когато е наличен.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Приглушаване на зачеркнатия текст';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Визуализации на съобщения в DM';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Режим на визуализация на съобщения в DM';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Всички съобщения';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Показване на визуализации на съобщения за всички разговори в DM';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Само непрочетени DM';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Показване на визуализации само за DM с непрочетени съобщения';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Няма';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Без визуализация на съобщенията в списъка с DM';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Екранен четец';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Контролирайте как $productName работи с екранни четци.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Обявяване на нови съобщения';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Позволява на екранните четци да обявяват нови съобщения, когато пристигат в отворения канал. Звуците за известия не се променят.';

  @override
  String get accessibilityTtsGroupTitle => 'Текст към говор';

  @override
  String get accessibilityTtsGroupDescription =>
      'Избери скорост за четене на текста.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Скорост на възпроизвеждане на говор';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Пусни примерен звук';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Спри примерния звук';

  @override
  String get accessibilityPreviewButtonLabel => 'Бутон за преглед';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Така изглеждат линковете: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Предварителен потребител';

  @override
  String get accessibilityKeyboardGroupTitle => 'Клавиатура';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Показване на рамка за фокус върху текстовото поле за чат';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Клавишът Esc изключва режим „Клавиатура“';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Показване на клавишните комбинации в контекстните менюта';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Потвърждаване преди започване на разговори';

  @override
  String get accessibilityAnimationGroupTitle => 'Анимация';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Намаленото движение е включено, така че анимациите на съдържанието са поставени на пауза по подразбиране. Все още можете да включите всяка от тях, за да продължи да се възпроизвежда.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Пускане на анимирани емоджита';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Автоматично възпроизвеждане на GIF файлове';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Автоматично възпроизвеждане на GIF файлове, когато $productName е на фокус';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Възпроизвежда се въпреки намаленото движение.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Поставено на пауза заради намаленото движение. Включи, за да продължат да се възпроизвеждат анимираните емоджита.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Поставено на пауза заради намаленото движение. Включи, за да продължат да се възпроизвеждат GIF файловете.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Анимации на стикери';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Предпочитания за анимация на стикери';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Винаги анимирай';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Стикерите винаги ще се анимират';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Анимирай при взаимодействие';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Стикерите ще се анимират, когато ги натиснеш';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Стикерите ще се анимират, когато ги посочиш или взаимодействаш с тях';

  @override
  String get accessibilityStickerNeverAnimateName => 'Никога не анимирай';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Стикерите никога няма да се анимират';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Винаги се анимират въпреки намаленото движение.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Намаленото движение ограничава стикерите да анимират при взаимодействие. Изберете „винаги анимиране“, за да отмените.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'По подразбиране анимациите се възпроизвеждат при взаимодействие на мобилни устройства, за да се пести батерия.';

  @override
  String get accessibilityMotionGroupTitle => 'Движение';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Синхронизиране на намаленото движение със системата';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Използвай системната настройка за намалено движение на това устройство или я персонализирай по-долу.';

  @override
  String get accessibilityReducedMotionOverrideLabel =>
      'Намаляване на движението';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Деактивиране на анимациите и преходите. В момента се контролира от системната ти настройка.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Деактивиране на анимациите и преходите в цялото приложение.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Анимираните емоджита, GIF файловете и стикерите остават под твой контрол в раздела „Анимация“.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Започване на обаждане?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Сигурни ли сте, че искате да започнете това обаждане?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel =>
      'Започване на разговор';

  @override
  String get accessibilityTtsSampleDescription =>
      'Чуйте примерния ред, изговорен с избраната от вас скорост.';

  @override
  String get accessibilityTtsSampleText =>
      'Док, аз съм от бъдещето. Дойдох тук с машина на времето, която ти изобрети. Сега ми трябва помощта ти, за да се върна в 1985 г.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Синтезът на реч е недостъпен на това устройство.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Възпроизвеждането на говор е неуспешно. Опитай отново или провери дали аудиоизходът работи.';

  @override
  String get ttsSubstitutionUnknownUser => 'неизвестен потребител';

  @override
  String get ttsSubstitutionUnknownRole => 'неизвестна роля';

  @override
  String get ttsSubstitutionUnknownChannel => 'неизвестен канал';

  @override
  String get ttsSubstitutionCodeBlock => 'кодов блок';

  @override
  String get ttsSubstitutionSpoiler => 'спойлер';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'емоджи $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'наклонена черта $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName каза: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'В отговор на $replyAuthorName, $authorName каза: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'изпрати стикер';

  @override
  String get ttsSentAttachment => 'изпрати прикачен файл';

  @override
  String ttsSentAttachments(int count) {
    return 'изпратени $count прикачени файла';
  }

  @override
  String get ttsSentEmbed => 'изпрати вградено съдържание';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author изпрати $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Изпрати прикачен файл';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username закачи съобщение в този канал.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username добави $userName в групата.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username добави някого в групата.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username напусна групата.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username премахна $userName от групата.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username премахна някого от групата.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username промени името на канала на $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username промени името на канала.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username смени иконата на канала.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username започна разговор.';
  }

  @override
  String get systemCallJoinTheCall => 'Присъединяване към разговора';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username започна разговор, който продължи $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Пропуснахте обаждане от $username, което продължи $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Пропуснахте обаждане от $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'няколко секунди';

  @override
  String get systemCallDurationMinute => 'една минута';

  @override
  String get systemCallDurationOneYear => '1 година';

  @override
  String get systemCallDurationOneMonth => '1 месец';

  @override
  String get systemCallDurationOneWeek => '1 седмица';

  @override
  String get systemCallDurationOneDay => '1 ден';

  @override
  String get systemCallDurationOneHour => '1 час';

  @override
  String systemCallDurationYears(int count) {
    return '$count години';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count месеца';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count седмици';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count дни';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count часа';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count минути';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Актуализирай $productName, за да видиш това съобщение.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Потвърждение на гласова връзка';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Вече сте свързани към този гласов канал от $count други устройства. Какво искате да направите?',
      one:
          'Вече сте свързани към този гласов канал от $count друго устройство. Какво искате да направите?',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Превключване към това устройство';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Просто се присъедини (запази другите връзки)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Не прави нищо, не искам да се присъединявам';

  @override
  String get voiceJoinFailedTitle =>
      'Не успях да се присъединя към гласовото повикване';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Не успяхме да прекъснем връзката с другите ви устройства. Опитайте отново след малко.';

  @override
  String get voiceChannelJoin => 'Присъединяване към гласов канал';

  @override
  String get voiceCallJoin => 'Присъединяване към разговора';

  @override
  String get voiceChannelJoinConnect => 'Свързване с гласов канал';

  @override
  String get voiceChannelNoConnectPermission =>
      'Нямаш разрешение да се присъединиш към този гласов канал';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Микрофонът, камерата и съдържанието на споделения екран са криптирани от край до край.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Микрофонът, камерата и съдържанието на споделения екран са криптирани от край до край.';

  @override
  String get voiceChannelE2eeBroken =>
      'Криптирането от край до край не е налично, защото в този гласов канал има неподдържан участник.';

  @override
  String get voiceCallE2eeBroken =>
      'Криптирането от край до край не е налично, защото в разговора има неподдържан участник.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Този клиент трябва да бъде актуализиран, преди да се присъедините към този криптиран разговор.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Не успяхме да стартираме микрофона ви. Все още сте в разговора.';

  @override
  String get voiceChannelStatusConnecting => 'Свързване…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Мобилно устройство';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Настолно устройство';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Общността заглуши';

  @override
  String get voiceParticipantTooltipMuted => 'Изключен звук';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Заглушен от общността';

  @override
  String get voiceParticipantTooltipDeafened => 'Звукът е изключен';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Връзка: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участници',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Напускане';

  @override
  String get voiceControlMute => 'Заглуши';

  @override
  String get voiceControlUnmute => 'Включване на звука';

  @override
  String get voiceControlDeafen => 'Изключване на звука';

  @override
  String get voiceControlUndeafen => 'Включване на звука';

  @override
  String get voiceControlVideo => 'Видео';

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
  String get voiceControlFlipCamera => 'Превключване на камерата';

  @override
  String get voiceControlScreenShare => 'Споделяне на екран';

  @override
  String get voiceScreenShareNotificationText => 'Споделяне на екрана ви.';

  @override
  String get voiceControlDisconnect => 'Прекъсване';

  @override
  String get voiceInChat => 'В гласов чат';

  @override
  String get voiceConnectionFailed => 'Връзката е прекъсната';

  @override
  String get voiceConnectionRetry => 'Опитай отново';

  @override
  String get voiceConnectionDismiss => 'Затвори';

  @override
  String get voiceCallControlsSheetLabel => 'Контроли на гласовия разговор';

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
  String get voiceConnectionDisconnected => 'Прекъснато';

  @override
  String voicePingMs(int currentLatency) {
    return 'Пинг: $currentLatency мс';
  }

  @override
  String get voiceMeasuringLatency => 'Измерване на латентност...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Към $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Преоразмеряване на страничната лента';

  @override
  String get voiceConnectionTitle => 'Гласова връзка';

  @override
  String get voiceConnectionAdvancedStats => 'Разширени';

  @override
  String get voiceShowCallAvatars => 'Покажи аватарите в разговора';

  @override
  String get voiceShowConnectionId => 'Покажи ID на връзката';

  @override
  String get voiceAudioProcessing => 'Обработка на аудио';

  @override
  String get voiceConnectionSessionSection => 'Сесия';

  @override
  String get voiceConnectionDurationLabel => 'Продължителност';

  @override
  String get voiceConnectionParticipantsLabel => 'Участници';

  @override
  String get voiceConnectionNetworkSection => 'Мрежа';

  @override
  String get voiceConnectionPingLabel => 'Пинг';

  @override
  String get voiceConnectionJitterLabel => 'Джитър';

  @override
  String get voiceConnectionSendLabel => 'Изпращане';

  @override
  String get voiceConnectionReceiveLabel => 'Получаване';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutesм $secondsс';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency мс';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter мс';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth кбит/с';
  }

  @override
  String get userAreaMuteMicrophone => 'Изключване на микрофона';

  @override
  String get userAreaUnmuteMicrophone => 'Включване на микрофона';

  @override
  String get userAreaUserSettings => 'Потребителски настройки';

  @override
  String get voiceParticipantMenuViewProfile => 'Преглед на профила';

  @override
  String get voiceParticipantMenuReport => 'Докладване';

  @override
  String get voiceParticipantMenuFocus => 'Фокусирай този човек';

  @override
  String get voiceParticipantMenuUnfocus => 'Отмени фокуса';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Изключване на микрофона в общността';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Изключване на целия звук в общността';

  @override
  String get voiceParticipantMenuUserVolume => 'Сила на звука на потребителя';

  @override
  String get voiceParticipantMenuStreamVolume => 'Сила на звука на потока';

  @override
  String get voiceParticipantMenuStopStreaming => 'Спиране на стрийминга';

  @override
  String get voiceControlChat => 'Чат';

  @override
  String get voiceCallViewModeLabel => 'Изглед';

  @override
  String get voiceCallViewModeGrid => 'Решетка';

  @override
  String get voiceCallViewModeFocus => 'Фокус';

  @override
  String get voicePanelSettingsSectionTitle => 'Настройки на гласа';

  @override
  String get voicePanelUseEarpieceLabel => 'Използвай слушалката';

  @override
  String get voiceOutputRouteSpeaker => 'Високоговорител';

  @override
  String get voiceOutputRouteEarpiece => 'Слушалка';

  @override
  String get voiceOutputRouteHeadset => 'Слушалки';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Смяна на аудио изхода';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Показвай само видеа';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Показвай само участници с включена камера.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Показване на моята камера';

  @override
  String get voicePrioritizeSpeakersLabel => 'Приоритизиране на говорещите';

  @override
  String get voiceTextChatShow => 'Покажи чата';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочетени съобщения',
      one: '$count непрочетено съобщение',
    );
    return 'Покажи чата с $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Необходим е достъп до камерата за видео.';

  @override
  String get voiceMicPermissionRequired =>
      'Разреши достъп до микрофона, за да включиш звука си в този разговор.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Не успяхме да стартираме споделянето на екрана. Моля, опитайте отново.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Разрешението за споделяне на екрана беше отказано.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Споделянето на екран не е налично на това устройство.';

  @override
  String get voiceWatchStream => 'Гледай стрийма';

  @override
  String get voiceStopWatching => 'Спиране на гледането';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Спиране на гледането на текущия поток';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Цял екран';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Изход от цял екран';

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
    return 'Мащаб $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Излъчвате';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Вашият стрийм е на живо за участниците.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Видео от човек, когото си блокирал';

  @override
  String get voiceLiveBadge => 'На живо';

  @override
  String get dmVoiceViewCall => 'Преглед на разговора';

  @override
  String get dmVoiceCallFullScreen => 'Цял екран';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Отвори разговора на цял екран';

  @override
  String get dmVoiceStripStatusConnecting => 'Свързване…';

  @override
  String get dmVoiceStripStatusInCall => 'В разговор';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Гласово повикване';

  @override
  String get dmVoiceCallBarConnecting => 'Свързване…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Директно повикване';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Групово обаждане';

  @override
  String get dmVoiceCallBarIssueFallback => 'Проблем с гласа';

  @override
  String get dmVoiceFullscreenTitle => 'Глас';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Гласово свързване';

  @override
  String get notificationsPageTitle => 'Известия';

  @override
  String get notificationsFilterUnreads => 'Непрочетени';

  @override
  String get notificationsFilterMentions => 'Споменавания';

  @override
  String get notificationsBookmarksTooltip => 'Отметки';

  @override
  String get notificationsMentionFilterTooltip => 'Филтриране на споменавания';

  @override
  String get notificationsMentionFiltersTitle => 'Филтри за споменавания';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Включи споменаванията @everyone и @here';

  @override
  String get notificationsMentionIncludeRoles =>
      'Включване на споменавания на роли';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Включване на споменаванията от всички общности';

  @override
  String get notificationsNoUnreadTitle => 'Няма непрочетени съобщения';

  @override
  String get notificationsNoUnreadBody => 'Всичко е прегледано.';

  @override
  String get notificationsNoMentionsTitle => 'Няма скорошни споменавания';

  @override
  String get notificationsNoMentionsBody =>
      'Всички @споменавания на теб ще се показват тук за 7 дни.';

  @override
  String get notificationsMentionsEndTitle => 'Достигна края';

  @override
  String get notificationsMentionsEndBody =>
      'Видял си всичките си скорошни споменавания. Не се тревожи, скоро ще се появят още.';

  @override
  String get notificationsJump => 'Премини';

  @override
  String get notificationsRemoveMentionTooltip => 'Премахване на споменаване';

  @override
  String get notificationsViewAllUnread => 'Преглед на всички непрочетени';

  @override
  String get notificationsMarkAsRead => 'Маркирай като прочетено';

  @override
  String get notificationsExpand => 'Разгъване';

  @override
  String get notificationsCollapse => 'Свиване';

  @override
  String get notificationsMessageUnavailable =>
      'Това съобщение не може да бъде заредено.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author те спомена в $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author ти отговори в $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author те спомена:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author ти отговори:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Изпрати отговор';

  @override
  String get notificationsRecentActivity => 'Скорошна активност';

  @override
  String get notificationsRemoveNotification => 'Премахване на известието';

  @override
  String characterCounterRemaining(int remaining) {
    return 'Остават още $remaining знака';
  }

  @override
  String get characterCounterTooLong => 'Съобщението е твърде дълго';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Съобщенията могат да са до $maxLengthString знака. Съкрати това съобщение, за да го изпратиш.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining символа остават. Вземете $productName, за да пишете до $premiumMaxLength символа.';
  }

  @override
  String get chatMessageFailedToSend => 'Неуспешно изпращане на съобщение';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Неуспешно изпращане на съобщение. Докоснете за опции.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Съобщението ви не може да бъде доставено. Обикновено това е така, защото не споделяте общност с получателя или получателя приема директни съобщения само от приятели. Може също да се наложи да коригирате собствените си настройки за поверителност на директните съобщения в $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Съобщението ти не можа да бъде доставено. Трябва да заявиш акаунта си, за да изпращаш директни съобщения.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Съобщението ти не можа да бъде доставено. Трябва да заявиш акаунта си, за да изпращаш съобщения.';

  @override
  String get chatSendFailureContentBlocked =>
      'Съобщението ти не можа да бъде доставено, защото беше отбелязано от системите ни за безопасност. Ако смяташ, че това е грешка, свържи се с поддръжката.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Съобщението ти не можа да бъде доставено, защото беше отбелязано от системите ни за безопасност. Ако смяташ, че това е грешка, свържи се с администраторите на тази инстанция.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Съобщението ви не може да бъде доставено, защото съдържа неподходящи емотикони или стикери, които не са разрешени в този контекст.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Само вие можете да видите това съобщение.';

  @override
  String get chatClientSystemDismiss => 'Скрий';

  @override
  String get privacyDashboardCommunicationSection => 'Комуникация';

  @override
  String get privacyDashboardProfilePrivacySection =>
      'Поверителност на профила';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Приятели и директни съобщения';

  @override
  String get privacyDashboardActivitySharingSection => 'Споделяне на активност';

  @override
  String get privacyDashboardSensitiveContentSection =>
      'Чувствително съдържание';

  @override
  String get privacyDashboardDataExportSection => 'Експорт на данни';

  @override
  String get privacyDashboardDataDeletionSection => 'Изтриване на данни';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Кой може да вижда пълния ти профил';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Приятели и всички общности';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Пълният ти профил е видим за приятелите ти и за всички в общностите ти';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Само приятели и малки общности';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Пълният ти профил е видим за приятелите ти и за членовете на общностите ти с 200 или по-малко членове';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Само приятели';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Пълният ти профил е видим само за приятелите ти';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Покани за приятелство';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Всеки';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Приятели на приятели';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Членове на общността';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Директни съобщения';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Разрешаване на директни съобщения от членове на общността';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Разрешаване на директни съобщения от ботове на общността';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Входящи повиквания';

  @override
  String get privacyDashboardAllowedCallers => 'Кой може да се обажда';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Блокиране на всички входящи повиквания';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Позволи само на приятели да ти се обаждат (препоръчително)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Позволи на приятели плюс допълнителни групи, които избереш';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Позволете на всеки да ви се обажда, дори непознати';

  @override
  String get privacyDashboardAdditionalGroups => 'Допълнителни групи';

  @override
  String get privacyDashboardRingBehavior => 'Поведение при звънене';

  @override
  String get privacyDashboardSilentCalls => 'Безшумни повиквания от всички';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Кой може да те добавя в групови чатове';

  @override
  String get privacyDashboardAllowedInvites => 'Разрешени покани';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Никой да не може да те добавя в групови чатове без твое разрешение';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Позволи само на приятели да те добавят без потвърждение (препоръчително)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Позволи на приятели плюс допълнителни групи да те добавят';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Позволете на всеки да ви добавя в групови чатове без запитване';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Гласова активност в „Активни сега“';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Споделяне на гласовата ти активност с приятели';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Да споделяш ли гласова активност с всички приятели?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Да спреш ли споделянето на гласова активност с всички приятели?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Предстои да започнеш да споделяш гласовата си активност с всичките си приятели, включително бъдещите. Това изпраща актуализация до всички тях и може да бъде променено отново чак след 24 часа.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Предстои да спреш да споделяш гласовата си активност с всичките си приятели, включително бъдещите. Това изпраща актуализация до всички тях и може да бъде променено отново чак след 24 часа.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Да, сподели с всички приятели';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Да, спри споделянето';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Налично отново след $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Споделянето на гласова активност е актуализирано';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Споделянето на гласова активност не можа да бъде актуализирано в момента';

  @override
  String get privacyDashboardDataExportDesc =>
      'Създай архив за изтегляне с данните от акаунта си, включително съобщения и URL адреси на прикачени файлове. Повечето хора искат всичко, но можеш да стесниш обхвата по-долу.';

  @override
  String get privacyDashboardExportMyData => 'Експортиране на моите данни';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Премахни завинаги съобщенията, изпратени от теб в DM, групови DM и общности. Процесът върви във фонов режим и ще получиш DM, когато приключи.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Изтриване на съобщенията ми';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Да се разрешат ли директни съобщения от членове на общността?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Да се блокират ли директните съобщения от членове на общността?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Да се разреши ли на ботовете да ти изпращат директни съобщения?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Да се блокират ли директните съобщения от ботове?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Искаш ли да разрешиш директни съобщения и от членове на съществуващите ти общности?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Искаш ли да блокираш и директните съобщения от членове на съществуващите ти общности?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Искаш ли ботовете от съществуващите ти общности също да могат да ти изпращат директни съобщения?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Искате ли да блокирате ботове и от съществуващите си общности?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Можете да промените тази настройка и за всяка общност, като натиснете продължително върху името на общността и изберете Настройки за поверителност.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Разрешаване за всички общности';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Блокиране за всички общности';

  @override
  String get privacyDashboardDmConfirmSkip => 'Пропусни тази стъпка';

  @override
  String get privacyDashboardDataRequestGoBack => 'Назад';

  @override
  String get privacyDashboardDataRequestExportTitle =>
      'Експортиране на моите данни';

  @override
  String get privacyDashboardDataRequestDeleteTitle =>
      'Изтриване на съобщенията ми';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Ще обработим заявката възможно най-скоро. Ще получиш имейл, когато архивът ти е готов.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Ще обработим това възможно най-скоро. Ще получиш DM от нас, когато е готово.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Какво да включиш';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Всичко';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Експортирай всяко изпратено от теб съобщение, плюс всичките си настройки на акаунта, членства и метаданни.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Персонализиран избор';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Избери кои видове разговори, общности и период да включиш в архива.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Избери какво да включиш';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Избери кои видове разговори да изчистиш.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Само места, до които вече нямам достъп';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Изтриване само на съобщения от общности и групови DM, които напусна или от които са те премахнали.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Кои разговори';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Избери кои видове разговори да се включат.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Отворени DM';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'Затворени DM';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Групови DM';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Общности';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Кои общности';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Филтър за общности';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Включване на всички освен избраните';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Само избраните';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'В момента не членуваш в общности.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Период от време';

  @override
  String get privacyDashboardDataRequestDateMode => 'Период от време';

  @override
  String get privacyDashboardDataRequestAllTime => 'За цялото време';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Персонализиран период';

  @override
  String get privacyDashboardDataRequestStartDate => 'Начална дата';

  @override
  String get privacyDashboardDataRequestEndDate => 'Крайна дата';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Остави което и да е поле празно, за да остане този край на периода неограничен.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Избери поне един вид разговор, който да включиш.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Началната дата трябва да е преди крайната дата.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Преглед и потвърждение';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Ще създадем архив за изтегляне с всички съобщения, изпратени от теб, и ще ти изпратим имейл, когато е готов. Линкът за изтегляне в този имейл изтича след 7 дни.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Ще създадем архив за изтегляне, който отговаря на филтрите по-долу, и ще ти изпратим имейл, когато е готов. Линкът за изтегляне в този имейл изтича след 7 дни.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Изтрий завинаги съобщенията, които отговарят на филтрите по-долу. Това действие не може да бъде отменено.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'След като това започне, няма връщане назад. Ще ти изпратим DM, когато приключи.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Заяви експорт';

  @override
  String get privacyDashboardDataRequestDeleteMessages =>
      'Изтриване на съобщения';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Обхват';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Разговори';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Общности';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Период от време';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Няма';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'От $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'До $end';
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
      other: '$count общности',
      one: '$count общност',
    );
    return 'Всички без $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count общности',
      one: '$count общност',
    );
    return 'Само $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Отворени директни съобщения';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Затворени директни съобщения';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Директни съобщения (отворени и затворени)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Групови DM';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Общности';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '$hours час',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минути',
      one: '$minutes минута',
    );
    return '$_temp0 и $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '$hours час',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минути',
      one: '$minutes минута',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунди',
      one: '$seconds секунда',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Неуспешно зареждане на настройките за поверителност';

  @override
  String get privacyDashboardRetry => 'Опитай отново';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Неуспешно запазване на настройките за чувствително съдържание.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Неуспешно изпълнение на заявката.';

  @override
  String get chatMessageDeleteFailed => 'Изтрий неуспешно съобщение';

  @override
  String get chatMessageAddReaction => 'Добавяне на реакция';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Докоснете двукратно съобщение, за да';

  @override
  String get doubleTapEditHint =>
      'Докосни двукратно свое съобщение, за да го редактираш';

  @override
  String get doubleTapReactionEdit => 'Редактиране';

  @override
  String get doubleTapReactionEditTitle => 'Редактиране на подразбиране';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Изберете емоджи за двойно докосване';

  @override
  String get messagesMediaGesturesSectionTitle => 'Жестове';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Настрой двукратното докосване и плъзгането върху съобщенията.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Емоджи за реакция';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Използва се, когато двукратното докосване добавя реакция.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Действие при двукратно докосване';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Добавяне на реакция';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Добавя емоджито ти по подразбиране за двукратно докосване като реакция.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Редактиране на съобщението';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Отваря редактора за съобщенията, които си изпратил. Другите съобщения не се засягат.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Нищо';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Двукратното докосване е изключено.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Плъзгане отдясно наляво';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Плъзгане за отговор';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Плъзни съобщение, за да отговориш, и задръж, за да редактираш свои съобщения.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Показване на подробностите за канала';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Плъзни съобщение или докосни заглавието на канала, за да отвориш подробностите за канала в страничен панел.';

  @override
  String get chatMessageEdit => 'Редактиране на съобщението';

  @override
  String get chatMessageReply => 'Отговор';

  @override
  String get notificationReplyPlaceholder => 'Съобщение';

  @override
  String get notificationReplyFailed => 'Неуспешно изпращане на отговор';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Съобщения';

  @override
  String get notificationChannelDirectMessages => 'Лични съобщения';

  @override
  String get notificationChannelForumPosts => 'Нови публикации във форума';

  @override
  String get notificationChannelMessagesSilent => 'Съобщения без звук';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Лични съобщения без звук';

  @override
  String get notificationChannelDescription => 'Съобщения и известия';

  @override
  String get notificationNewMessageFallback => 'Ново съобщение';

  @override
  String get notificationLocalUserName => 'Аз';

  @override
  String get notificationGroupDmTitle => 'Групов разговор';

  @override
  String get notificationUnknownSender => 'Неизвестен';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get chatMessageForward => 'Препращане';

  @override
  String get forwardMessageTitle => 'Препращане на съобщение';

  @override
  String get forwardSearchHint => 'Търсене на канали или директни съобщения';

  @override
  String get forwardDirectMessagesSection => 'Директни съобщения';

  @override
  String get forwardCommentHint => 'Добавяне на коментар (по избор)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Изпрати ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Няма намерени канали';

  @override
  String get forwardSuccessToast => 'Съобщението е препратено';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Коментарите са недостъпни, защото избраният канал има активиран режим на забавяне.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Изчаква се да изтече бавният режим в един или повече избрани канала.';

  @override
  String get slowmodeRateLimitedTitle => 'Бавният режим е активен';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Включен е бавен режим — изчакайте $duration, преди да изпратите друго съобщение.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Директното качване е забранено по време на бавен режим.';

  @override
  String get shareMediaTitle => 'Сподели в';

  @override
  String get shareMediaMessageHint => 'Добавете съобщение по избор…';

  @override
  String get shareMediaSendButton => 'Изпращане';

  @override
  String get shareMediaSuccessToast => 'Медията е споделена';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Споделено с $count дестинации';
  }

  @override
  String get shareMediaFailedToast => 'Неуспешно споделяне на медия';

  @override
  String get forwardDestinationNoSendPermission =>
      'Не можете да изпращате съобщения тук';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Не можете да вграждате връзки тук';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Не можете да прикачвате файлове тук';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Изпращането на съобщения е деактивирано в тази общност';

  @override
  String get forwardDestinationTimedOut =>
      'Времето ви за изчакване в тази общност изтече';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Бавно режим - изчакайте $remaining';
  }

  @override
  String get chatMessageCopyText => 'Копирай съобщението';

  @override
  String get chatMessageCopyEmbedText =>
      'Копирай текста на вграденото съобщение';

  @override
  String get chatMessageTranslate => 'Преведи';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Преведено от $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Виж оригинала';

  @override
  String get chatMessageSeeTranslation => 'Виж превода';

  @override
  String get chatMessageTranslating => 'Превеждане…';

  @override
  String get chatMessageTranslateFailed =>
      'Не успях да преведа това съобщение.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Преводът не е наличен на това устройство.';

  @override
  String get chatMessageSpeak => 'Прочитане на съобщението';

  @override
  String get chatMessageStopSpeaking => 'Спиране на прочитането';

  @override
  String get chatMessagePin => 'Закачи съобщението';

  @override
  String get chatMessageUnpin => 'Откачи съобщението';

  @override
  String get chatMessageUnpinIt => 'Откачи го';

  @override
  String get chatMessageBookmark => 'Добавяне на съобщение в отметки';

  @override
  String get chatMessageRemoveBookmark => 'Премахване на отметката';

  @override
  String get chatMessageMarkAsUnread => 'Маркирай като непрочетено';

  @override
  String get chatMessageCopyMessageLink => 'Копирай линка към съобщението';

  @override
  String get chatMessageOpenLink => 'Отваряне на линка';

  @override
  String get chatMessageCopyLink => 'Копирай линка';

  @override
  String get chatMessageCopyMessageId => 'Копирай ID на съобщението';

  @override
  String get chatMessageViewReactions => 'Преглед на реакциите';

  @override
  String get chatMessageRemoveAllReactions => 'Премахване на всички реакции';

  @override
  String get chatMessageDebug => 'Отстраняване на грешки в съобщението';

  @override
  String get messageAlertNote => 'Бележка';

  @override
  String get messageAlertTip => 'Съвет';

  @override
  String get messageAlertImportant => 'Важно';

  @override
  String get messageAlertWarning => 'Предупреждение';

  @override
  String get messageAlertCaution => 'Внимание';

  @override
  String get chatMessageDebugSheetTitle =>
      'Отстраняване на грешки в съобщението';

  @override
  String get chatMessageDebugCopyJson => 'Копирай JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON на съобщението е копиран в клипборда';

  @override
  String get chatReactionsSheetTitle => 'Реакции';

  @override
  String get chatReactionsSheetEmpty => 'Все още никой не е реагирал с това.';

  @override
  String get chatReactionAddFailed => 'Неуспешно добавяне на реакция';

  @override
  String get chatReactionRemoveFailed => 'Неуспешно премахване на реакция';

  @override
  String get chatMessageReport => 'Докладване на съобщение';

  @override
  String get reportFlowTitleMessage => 'Докладване на съобщение';

  @override
  String get reportFlowTitleUserProfile => 'Докладване на профил';

  @override
  String get reportFlowTitleCommunity => 'Докладване на общност';

  @override
  String get reportFlowSummaryTitle => 'Провери сигнала си';

  @override
  String get reportFlowSummarySubtitle =>
      'Увери се, че всичко изглежда правилно, преди да го изпратиш.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Докладвай само онова, което искрено смяташ, че нарушава правилата. Злоупотребата със сигнали противоречи на $guidelines ни.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'насоките на общността';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Докладвай само онова, което искрено смяташ, че нарушава правилата, и моля те, не изпращай един и същ сигнал два пъти.';

  @override
  String get reportFlowSelectedMessage => 'Съобщение, което докладваш';

  @override
  String get reportFlowSelectedPerson => 'Човек, когото докладваш';

  @override
  String get reportFlowSelectedCommunity => 'Общност, която докладваш';

  @override
  String get reportFlowReportCategory => 'Отговорите ти';

  @override
  String get reportFlowSubmit => 'Изпращане на сигнал';

  @override
  String get reportFlowBack => 'Назад';

  @override
  String get reportFlowNext => 'Напред';

  @override
  String get reportFlowDone => 'Готово';

  @override
  String get reportFlowThankYouTitle => 'Сигналът е изпратен';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'Благодарим, че сигнализира за това';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Екипът за безопасност на $productName ще прегледа сигнала ти. Няма да разкриваме, че идва от теб.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Администраторите на тази инстанция ще прегледат сигнала ти. Няма да разкриваме, че идва от теб.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Благодарим, че ни каза. Само по себе си това не нарушава правилата ни, затова не изпратихме сигнал. Ако е насочено към някого или съдържа обидни думи, докладвай отново и избери „Обидно или вредно съдържание“.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Благодарим, че ни каза. Само по себе си това не нарушава правилата ни, затова не изпратихме сигнал.';

  @override
  String get reportFlowMoreYouCanDo => 'Възможностите ти';

  @override
  String reportFlowBlockName(String name) {
    return 'Блокиране на $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Скрива съобщенията им и им пречи да ти пишат';

  @override
  String get reportFlowBlockButton => 'Блокиране';

  @override
  String get reportFlowBlockedButton => 'Блокирано';

  @override
  String get reportFlowUrgentBanner =>
      'Ако някой е в непосредствена опасност, първо се свържи с местните служби за спешна помощ.';

  @override
  String get reportFlowLoadFailed =>
      'Не успяхме да заредим формуляра за подаване на сигнал.';

  @override
  String get reportFlowTryAgain => 'Опитай отново';

  @override
  String get reportFlowOutdated =>
      'Формулярът за подаване на сигнал се промени. Моля, започни отначало.';

  @override
  String get reportFlowAlreadyReported =>
      'За това съобщение вече има подаден от теб сигнал.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'За този профил днес вече има подаден от теб сигнал.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Вече си подал сигнал за тази общност.';

  @override
  String get reportFlowRateLimited =>
      'Изпращаш сигнали твърде бързо. Опитай отново по-късно.';

  @override
  String get reportFlowSubmitFailed =>
      'Сигналът ти не беше изпратен. Опитай отново.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Заяви акаунта си и потвърди имейла си, за да изпращаш сигнали.';

  @override
  String get chatMessageSuppressEmbeds => 'Скриване на вградените елементи';

  @override
  String get chatMessageUnsuppressEmbeds => 'Показване на вградените елементи';

  @override
  String get chatMessageDelete => 'Изтриване на съобщението';

  @override
  String get chatMessageDeleteConfirmTitle => 'Изтриване на съобщението';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Сигурни ли сте, че искате да изтриете това съобщение?';

  @override
  String get chatMessageDeleteAttachment => 'Изтриване на прикачен файл';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Сигурни ли сте, че искате да изтриете този прикачен файл?';

  @override
  String get chatMessageEditAttachmentAltText =>
      'Редактиране на алтернативен текст';

  @override
  String get chatMessageMore => 'Още';

  @override
  String get chatEditingMessage => 'Редактиране на съобщение';

  @override
  String get chatReplyOriginalDeleted => 'Оригиналното съобщение е изтрито';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Неуспешно зареждане на оригиналното съобщение';

  @override
  String get chatReplyAttachedMedia => 'Съобщението съдържа прикачени медии';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count блокирани съобщения',
      one: '$count блокирано съобщение',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count потенциални спам съобщения',
      one: '$count потенциално спам съобщение',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Отговорът е скрит, защото оригиналният автор е блокиран.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Отговорът е скрит, защото оригиналният автор е маркиран като спамер.';

  @override
  String get devMarkAsSpamLocally => 'Маркирай като спам (локално)';

  @override
  String get devIgnoreSpamFlag => 'Игнориране на сигнал за спам';

  @override
  String get chatMessagesLoadError => 'Не успяхме да заредим съобщенията.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Съобщенията не можаха да се заредят';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Да промениш ли предпочитанието за споменаване?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname предпочита отговори с @споменаване. Да изпратя ли без споменаване все пак?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname предпочита отговори без @споменаване. Да изпратя ли със споменаване все пак?';
  }

  @override
  String get chatReplyMentionIgnorePreference =>
      'Игнориране на предпочитанието';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Кликни, за да изключиш известяването на потребителя, на когото отговаряш.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Кликни, за да включиш известяването на потребителя, на когото отговаряш.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Споменаване на потребителя, на когото е отговорено';

  @override
  String get chatReplyMentionOn => 'ВКЛ.';

  @override
  String get chatReplyMentionOff => 'ИЗКЛ.';

  @override
  String chatReplyingTo(String authorName) {
    return 'В отговор на $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Препратено от $source';
  }

  @override
  String get chatForwardedLabel => 'Препратено';

  @override
  String get chatForwardedFromLabel => 'Препратено от';

  @override
  String get chatReplyCancel => 'Отказ на отговора';

  @override
  String get chatEditMessageHint => 'Редактиране на съобщението';

  @override
  String get chatEditNoChanges => 'Няма промени за запазване';

  @override
  String get chatEditFailed => 'Съобщението ти не беше актуализирано';

  @override
  String get chatEditFailedEditAgain => 'Редактирай отново';

  @override
  String get chatChannelNotReady =>
      'Този канал все още не е готов. Опитайте отново след малко.';

  @override
  String get chatMessageEdited => '(редактирано)';

  @override
  String get chatMessageSilent => 'Това беше @silent съобщение.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Днес в $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Вчера в $time';
  }

  @override
  String get mediaViewerImagePreview => 'Преглед на изображението';

  @override
  String get mediaViewerClose => 'Затваряне на прегледа на медия';

  @override
  String get mediaViewerOpenInBrowser => 'Отваряне в браузър';

  @override
  String get mediaViewerOptions => 'Опции за медия';

  @override
  String get mediaViewerCopyLink => 'Копирай линка';

  @override
  String get mediaViewerForward => 'Препращане';

  @override
  String get mediaViewerZoomIn => 'Увеличаване';

  @override
  String get mediaViewerZoomOut => 'Намаляване';

  @override
  String get mediaViewerPreviousAttachment => 'Предишен прикачен файл';

  @override
  String get mediaViewerNextAttachment => 'Следващ прикачен файл';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Прикачен файл $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Затвори';

  @override
  String get videoPlayerPlay => 'Пусни';

  @override
  String get videoPlayerPause => 'Пауза';

  @override
  String get videoPlayerVolume => 'Сила на звука';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Скорост на възпроизвеждане ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Цял екран';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Показване/скриване на контролите за видео';

  @override
  String get chatAttachmentVideoMute => 'Заглуши видеото';

  @override
  String get chatAttachmentVideoUnmute => 'Включване на звука на видеото';

  @override
  String get chatAttachmentVideoPlay => 'Пусни видеото';

  @override
  String get chatAttachmentVideoPause => 'Пауза на видеото';

  @override
  String get chatAttachmentVideoProgress => 'Напредък на видеото';

  @override
  String get chatVideoPlaybackFailed =>
      'Не може да се възпроизведе това видео.';

  @override
  String get chatImageCouldNotLoad => 'Изображението не можа да бъде заредено.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Известява потребителите с тази роля, които имат разрешение да виждат този канал.';

  @override
  String get composerAutocompleteSuggestions => 'Предложения';

  @override
  String get composerAutocompleteCommandsHeading => 'Команди';

  @override
  String get composerAutocompleteChoicesHeading => 'Опции';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Незадължителни аргументи';

  @override
  String get composerAutocompleteMediaHeading => 'Медия';

  @override
  String get composerAutocompleteStickersHeading => 'Стикери';

  @override
  String get composerAutocompleteEmojisHeading => 'Емоджита';

  @override
  String get composerAutocompleteGifsHeading => 'GIF файлове';

  @override
  String get composerAutocompleteNoGifs => 'Не са намерени GIF файлове';

  @override
  String get composerCommandShrugDescription =>
      'Добавя ¯\\_(ツ)_/¯ към съобщението ти.';

  @override
  String get composerCommandTableflipDescription =>
      'Добавя (╯°□°)╯︵ ┻━┻ към съобщението ти.';

  @override
  String get composerCommandUnflipDescription =>
      'Добавя ┬─┬ ノ( ゜-゜ノ) към съобщението ти.';

  @override
  String get composerCommandMeDescription =>
      'Изпращане на съобщение за действие (показва се в курсив).';

  @override
  String get composerCommandSpoilerDescription =>
      'Изпращане на съобщение със спойлер (обвива се в тагове за спойлер).';

  @override
  String get composerCommandTtsDescription =>
      'Изпращане на съобщение с преобразуване на текст в говор.';

  @override
  String get composerCommandNickDescription =>
      'Промени прякора си в тази общност.';

  @override
  String get composerCommandKickDescription =>
      'Изгонване на член от тази общност.';

  @override
  String get composerCommandBanDescription =>
      'Забраняване на достъп на член до тази общност.';

  @override
  String get composerCommandMsgDescription =>
      'Изпращане на директно съобщение до потребител.';

  @override
  String get composerCommandSavedDescription => 'Изпращане на запазена медия.';

  @override
  String get composerCommandStickerDescription => 'Изпращане на стикер.';

  @override
  String get composerCommandGifDescription => 'Търсене и изпращане на GIF.';

  @override
  String get composerCommandMemberOption =>
      'Членът, към когото е насочено действието.';

  @override
  String get composerCommandReasonOption => 'Причина (по избор).';

  @override
  String get composerCommandMessageOption =>
      'Съобщението, което да се изпрати.';

  @override
  String get composerCommandQueryOption => 'Какво да търсиш.';

  @override
  String get composerCommandNicknameOption =>
      'Новият ти прякор или остави празно, за да го нулираш.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Колко от скорошните съобщения на члена да бъдат изтрити.';

  @override
  String get composerCommandDeleteMessagesNone => 'Не изтривай нищо';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Предишни $count дни';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Последните 24 часа';

  @override
  String get composerCommandOptionRequired =>
      'Тази опция е задължителна. Въведи стойност.';

  @override
  String get composerCommandClear => 'Изчистване на командата';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Промени прякора си в тази общност от **$previousNickname** на **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Неизвестен потребител';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Не успях да изпратя съобщение до **$username**. Възможно е той/тя да е деактивирал/а личните съобщения или да сте блокиран/а.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count още';
  }

  @override
  String get addGuildModalTitle => 'Добавяне на общност';

  @override
  String get addGuildModalLandingDescription =>
      'Създай нова общност или се присъедини към съществуваща.';

  @override
  String get addGuildCreateCommunity => 'Създаване на общност';

  @override
  String get addGuildJoinCommunity => 'Присъединяване към общността';

  @override
  String get addGuildImportDiscordTemplate =>
      'Импортиране на шаблон от Discord';

  @override
  String get addGuildJoinTitle => 'Присъединяване към общност';

  @override
  String get addGuildJoinDescription =>
      'Въведи линка за покана, за да се присъединиш към общност.';

  @override
  String get addGuildInviteLinkLabel => 'Линк за покана';

  @override
  String get addGuildJoinSubmit => 'Присъединяване към общността';

  @override
  String get addGuildInviteInvalid => 'Тази покана е невалидна или е изтекла.';

  @override
  String get addGuildCreateTitle => 'Създаване на общност';

  @override
  String get addGuildCreateDescription =>
      'Създай общност, в която ти и приятелите ти да си чатите.';

  @override
  String get addGuildCreateNameLabel => 'Име на общността';

  @override
  String get addGuildCreateSubmit => 'Създаване на общност';

  @override
  String get addGuildCreateFailed =>
      'Не успяхме да създадем общността. Моля, опитайте отново.';

  @override
  String get addGuildCreateClaimTitle => 'Заяви акаунта си';

  @override
  String get addGuildCreateClaimDescription =>
      'Трябва да заявиш акаунта си, преди да можеш да създадеш общност.';

  @override
  String get addGuildCreateVerifyTitle => 'Потвърди имейла си';

  @override
  String get addGuildCreateVerifyDescription =>
      'Трябва да потвърдиш имейл адреса си, преди да можеш да създадеш общност.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Анимираните икони не се поддържат при създаване на нова общност. Използвай статично изображение.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Създавайки общност, вие се съгласявате да следвате и спазвате ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Правила на общността на $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Тази инстанция е единична общност, така че не могат да бъдат създадени допълнителни общности.';

  @override
  String get addGuildCreateChangeIcon => 'Смяна на икона';

  @override
  String get addGuildCreateIconLabel => 'Икона на общността';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Макс. 10MB. Препоръчително: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Поставете URL адрес на шаблон от Discord, за да импортирате неговата структура в нова общност.';

  @override
  String get addGuildImportUrlLabel => 'URL на шаблон';

  @override
  String get addGuildImportUrlInvalid =>
      'Въведете валиден URL адрес или код на шаблон на Discord.';

  @override
  String get addGuildImportFetchFailed =>
      'Не успяхме да изтеглим шаблона за общността. Шаблонът може да не съществува или външната услуга да е недостъпна.';

  @override
  String get addGuildImportInvalidResponse =>
      'Това не изглежда като валиден отговор на шаблон.';

  @override
  String get addGuildImportTemplateLabel => 'Шаблон';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount текстови, $voiceChannelCount гласови, $categoryCount категории, $roleCount роли';
  }

  @override
  String get addGuildImportRemoveIcon => 'Премахване на икона';

  @override
  String get addGuildImportTemplateInvalid =>
      'Данните за шаблона на общността са невалидни или повредени.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Премахване на всички реакции';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Сигурни ли сте, че искате да премахнете всички реакции от това съобщение?';

  @override
  String get chatMessagePinConfirm => 'Закачи';

  @override
  String get chatMessagePinConfirmDescription =>
      'Закачи това съобщение в канала, за да го виждат всички.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Откачи съобщението';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Да върнем ли това закачено съобщение назад във времето?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username закачи $messageLink в този канал. Вижте $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'съобщение';

  @override
  String get systemPinMessageAllPinsLink => 'всички прикачени съобщения';

  @override
  String get channelPinsEmptyTitle => 'Няма закачени съобщения';

  @override
  String get channelPinsEmptyDescription =>
      'Закачените съобщения се показват тук.';

  @override
  String get channelDetailsFallbackTitle => 'Подробности';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Групов личен чат · $count членове';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Затвори разговора си с $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Напуснете $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Настройки на канала';

  @override
  String get channelDetailsGroupSettingsTitle => 'Настройки на групата';

  @override
  String get channelDetailsDmSettingsTitle => 'Настройки за DM';

  @override
  String get channelDetailsInvitePeople => 'Покани хора';

  @override
  String get channelDetailsCopyLink => 'Копирай линка';

  @override
  String get channelMenuCopyChannelLink => 'Копирай линка към канала';

  @override
  String get channelMenuCopyRedirectLink => 'Копирай връзка за пренасочване';

  @override
  String get channelDetailsAddFriendsToGroup =>
      'Добавяне на приятели в групата';

  @override
  String get channelDetailsGroupInvites => 'Покани за група';

  @override
  String get channelDetailsEditChannel => 'Редактиране на канала';

  @override
  String get channelDetailsDeleteChannel => 'Изтриване на канала';

  @override
  String get channelSettingsEditCategory => 'Редактиране на категория';

  @override
  String get channelSettingsTabOverview => 'Общ преглед';

  @override
  String get channelSettingsTabPermissions => 'Разрешения';

  @override
  String get channelSettingsTabInvites => 'Покани';

  @override
  String get channelSettingsTabWebhooks => 'Уебхукове';

  @override
  String get channelSettingsDeleteChannel => 'Изтриване на канала';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Сигурни ли сте, че искате да изтриете $channelName? Това действие не може да бъде отменено.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Сигурни ли сте, че искате да изтриете $categoryName? Това действие не може да бъде отменено.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Изтриване на категорията';

  @override
  String get channelSettingsChannelUpdated => 'Каналът е актуализиран';

  @override
  String get channelSettingsChannelName => 'Име на канала';

  @override
  String get channelSettingsCategoryName => 'Име на категорията';

  @override
  String get channelSettingsMyCategory => 'Моята категория';

  @override
  String get categoryExpandCategory => 'Разгъване на категорията';

  @override
  String get categoryCollapseCategory => 'Свиване на категорията';

  @override
  String get categoryExpandAllCategories => 'Разгъване на всички категории';

  @override
  String get categoryCollapseAllCategories => 'Свиване на всички категории';

  @override
  String get categoryMuteCategory => 'Изключване на известията за категорията';

  @override
  String get categoryUnmuteCategory => 'Включване на известията за категорията';

  @override
  String get categoryCopyCategoryId => 'Копирай ID на категорията';

  @override
  String get categoryIdCopied => 'ID на категорията е копирано';

  @override
  String get channelSettingsChannelNamePlaceholder => 'общи';

  @override
  String get channelSettingsUrl => 'URL адрес';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Тема';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Добавяне на тема към този канал';

  @override
  String get channelSettingsInsertEmoji => 'Вмъкване на емоджи';

  @override
  String get channelSettingsTopicTooLongTitle =>
      'Темата на канала е твърде дълга.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Съкрати темата и опитай отново.';

  @override
  String get channelSettingsSlowmode => 'Бавен режим';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Време между съобщенията. „$bypassSlowmodePermissionLabel“ може да го заобиколи.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Изкл';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds секунди';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes минути';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours часа';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute минута';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour час';
  }

  @override
  String get channelSettingsVoiceQuality => 'Качество на гласа';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'По-висока скорост на трансфер = по-добро качество и по-висока употреба на трафик.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits кбит/с';
  }

  @override
  String get channelSettingsParticipantLimit => 'Лимит на участниците';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Максимален брой членове, които могат да се присъединят едновременно. 0 означава неограничен.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участници',
      one: '$count участник',
      zero: '∞ Без ограничение',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Ограничение на връзките';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Максимален брой активни връзки, които един член може да поддържа в този канал.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count връзки',
      one: '$count връзка',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Гласов регион';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Изберете гласов регион за този канал. Автоматично използва най-близкия регион.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Автоматично';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Неуспешно зареждане на гласовите региони';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Опитай отново след малко.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Задай нивото $scopeLevel за този канал. Съдържание за възрастни се показва зад предпазна мярка преди влизане.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Наследяване';

  @override
  String get channelSettingsMatureContentOn => 'Вкл';

  @override
  String get channelSettingsMatureContentOff => 'Изкл';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Маркира този канал като съдържащ неподходящо съдържание.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Остави този канал без ограничения за съдържание за възрастни.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Наследено от $inheritedSourceLabel: включено';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Наследено от $inheritedSourceLabel: изключено';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Категория';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Общност';

  @override
  String get channelSettingsContentWarningToggle =>
      'Показване на предупреждение за съдържание в този канал';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Включва подкана за съгласие преди влизане в този канал.';

  @override
  String get channelSettingsContentWarningText =>
      'Персонализиран текст за предупреждение';

  @override
  String get channelSettingsContentWarningDefault =>
      'Тук има чувствително съдържание.';

  @override
  String get channelSettingsUnknownRole => 'Неизвестна роля';

  @override
  String get channelSettingsUnknownUser => 'Неизвестен потребител';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Изключения за достъп';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Редактиране на достъпа за $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Назад към презаписванията';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Задаване на основния достъп за този канал';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Конфигуриране на изключенията за тази роля';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Конфигуриране на изключенията за този член';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Търсене на разрешения…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Достъпът до канала е актуализиран';

  @override
  String get channelSettingsPermissionsTitle => 'Контрол на достъпа';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Този канал е синхронизиран с родителската категория ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Този канал не е синхронизиран с родителската категория ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Синхронизиране с категорията';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Каналът е синхронизиран с родителската категория';

  @override
  String get channelSettingsPermissionsAddOverride => 'Добавяне на изключение';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Търсене на роли или членове…';

  @override
  String get channelSettingsDeleteInvite => 'Изтриване на покана';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Изтриване на тази покана? Това действие не може да бъде отменено.';

  @override
  String get channelSettingsCopyInviteCode => 'Копирай код за покана';

  @override
  String get channelSettingsCopyInviteUrl => 'Копирай URL адреса за покана';

  @override
  String get channelSettingsWebhookCreated => 'Уебхукът е създаден';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Неуспешно създаване на уебхук';

  @override
  String get channelSettingsCreateWebhook => 'Създаване на уебхук';

  @override
  String get channelSettingsInvitesDescription =>
      'Управлявай линковете за покани за този канал.';

  @override
  String get channelSettingsInvitesCreate => 'Създаване на покана';

  @override
  String get channelSettingsInvitesEmpty => 'Няма линкове за покани';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Този канал все още няма линкове за покани. Създай такъв, за да поканиш хора в канала.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Възникна грешка при зареждането на линковете за покани за този канал. Опитай отново.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Управлявай входящите уебхукове, които могат да публикуват съобщения в този канал.';

  @override
  String get channelSettingsWebhooksEmpty => 'Няма уебхукове';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Няма конфигурирани уебхукове за този канал. Създай уебхук, за да позволиш на външни приложения да публикуват съобщения.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Този канал не поддържа уебхукове.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'За да преглеждате и редактирате уебкуки за този канал, се нуждаете от разрешението „$permission“.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Неуспешно зареждане на уебхукове';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Възникна грешка при зареждането на уебхуковете за този канал. Опитай отново.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Създадено от $creator на $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Аватар';

  @override
  String get channelSettingsWebhooksUploadImage => 'Качване на изображение';

  @override
  String get channelSettingsWebhooksRemove => 'Премахване';

  @override
  String get channelSettingsWebhooksName => 'Име';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Име на уебхука';

  @override
  String get channelSettingsWebhooksChannel => 'Канал';

  @override
  String get channelSettingsWebhooksUrl => 'URL адрес на уебхука';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Копирай URL адреса на уебхука';

  @override
  String get channelSettingsWebhooksDelete => 'Изтриване на уебхук';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Неуспешно изтриване на уебхука';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Искаш ли да изтриеш този уебхук? Не може да бъде отменено.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Опитай отново след малко.';

  @override
  String get channelMenuOpenChat => 'Отваряне на чата';

  @override
  String get channelMenuDuplicateChannel => 'Дублиране на канала';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Новият канал ще използва разрешенията от $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Новият гласов канал ще използва разрешенията, ограничението за потребители и битрейта от $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Преместване в категория';

  @override
  String get channelMenuNoCategory => 'Без категория';

  @override
  String get channelMoveCategoryFullTitle => 'Категорията е пълна';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Тази категория вече съдържа максималния брой от $maxChannelsPerCategory канала.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Нулиране на състоянието на съгласието за съдържание за възрастни';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Да изтриеш ли съобщенията си в този канал?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Това ще изтрие завинаги всяко съобщение, което си изпращал в този канал. Това действие не може да бъде отменено.';

  @override
  String get channelMenuDeleteMyMessagesConfirm =>
      'Изтриване на съобщенията ми';

  @override
  String get channelMenuDeletedYourMessages => 'Изтрихте вашите съобщения';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Съобщенията ти не можаха да бъдат изтрити';

  @override
  String get channelDetailsSystemMessage => 'Системно съобщение';

  @override
  String get channelDetailsTextChannel => 'Текстов канал';

  @override
  String get channelDetailsVoiceChannel => 'Гласов канал';

  @override
  String get channelDetailsCategory => 'Категория';

  @override
  String get channelDetailsLinkChannel => 'Свързване на канал';

  @override
  String get channelDetailsGenericChannel => 'Канал';

  @override
  String get channelDetailsMutedConversation => 'Заглушен разговор';

  @override
  String get channelDetailsUnmutedConversation =>
      'Разговорите вече не са заглушени';

  @override
  String get channelDetailsMutedChannel => 'Заглушен канал';

  @override
  String get channelDetailsUnmutedChannel => 'Каналът е отменен';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Настройките за известия са актуализирани';

  @override
  String get channelDetailsTabMembers => 'Членове';

  @override
  String get channelDetailsTabPins => 'Закачени';

  @override
  String get channelDetailsActionMute => 'Заглуши';

  @override
  String get channelDetailsActionUnmute => 'Включване на звука';

  @override
  String get channelDetailsActionSearch => 'Търсене';

  @override
  String get channelDetailsActionMore => 'Още';

  @override
  String get channelDetailsMembersEmptyTitle => 'Няма членове за показване';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Членовете ще се появят тук, след като данните за общността бъдат заредени.';

  @override
  String get memberListPermissionDeniedTitle => 'Не можеш да виждаш членове';

  @override
  String get memberListPermissionDeniedBody =>
      'Не можеш да видиш членовете на този канал в тази общност';

  @override
  String get memberListUnavailableTitle => 'Списъкът с членове не е наличен';

  @override
  String get memberListUnavailableBody =>
      'Списъците с членове временно не са налични в тази общност';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Не успяхме да заредим пиновете';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Членовете с разрешение „Закачане на съобщения“ могат да закачат съобщения, които всеки да вижда.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Можете да закачите съобщения в този разговор, за да ги виждат всички.';

  @override
  String get channelDetailsPinsEndReached => 'Достигна края';

  @override
  String get channelHeaderPinnedMessages => 'Закачени съобщения';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Закачени съобщения, непрочетени';

  @override
  String get channelHeaderMemberList => 'Списък с членове';

  @override
  String get channelHeaderInbox => 'Входящи';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Настройки на известията, заглушено';

  @override
  String get channelHeaderOpenDetails => 'Отваряне на подробностите за канала';

  @override
  String get channelDetailsSearchTitle => 'Търсене';

  @override
  String get channelDetailsSearchHint => 'Търсене в съобщенията';

  @override
  String get channelDetailsSearchFilterFrom => 'От';

  @override
  String get channelDetailsSearchFilterHas => 'Има';

  @override
  String get channelDetailsSearchFilterIn => 'В';

  @override
  String get channelDetailsSearchFilterMentions => 'Споменавания';

  @override
  String get channelDetailsSearchFilterMore => 'Още';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Активен';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count канала';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count потребители';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Потребител';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Бот';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Уебхук';

  @override
  String get channelDetailsSearchFilterByChannel => 'Филтриране по канал';

  @override
  String get channelDetailsSearchChannelsHint => 'Търсене на канали';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Няма намерени канали';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Закачени';

  @override
  String get channelDetailsSearchPinnedTrue => 'Само пинове';

  @override
  String get channelDetailsSearchPinnedFalse => 'Изключи закачени';

  @override
  String get channelDetailsSearchClearFilter => 'Изчистване';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Тип автор';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Дата';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Режим на дата';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Избери дата';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Връзка към хост';

  @override
  String get channelDetailsSearchMoreFiltersFileName =>
      'Името на файла съдържа';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Разширение на файла';

  @override
  String get channelDetailsSearchContentPoll => 'Анкета';

  @override
  String get channelDetailsSearchContentPollDescription => 'Съобщения с анкета';

  @override
  String get channelDetailsSearchContentForward => 'Препращане';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Препратени съобщения';

  @override
  String get channelDetailsSearchFilterSort => 'Сортиране';

  @override
  String get channelHeaderSearchFiltersTitle => 'Филтри за търсене';

  @override
  String get channelHeaderSearchRecentTitle => 'Скорошни търсения';

  @override
  String get channelHeaderSearchUsersTitle => 'Потребители';

  @override
  String get channelHeaderSearchChannelsTitle => 'Канали';

  @override
  String get channelHeaderSearchValuesTitle => 'Стойности';

  @override
  String get channelHeaderSearchDatesTitle => 'Дати';

  @override
  String get channelHeaderSearchDefaultBadge => 'По подразбиране';

  @override
  String get channelHeaderSearchClearHistory => 'Изчистване';

  @override
  String get channelSearchRemoveRecent => 'Премахване от скорошните търсения';

  @override
  String get channelSearchFiltersButton => 'Филтри';

  @override
  String get channelSearchFilterMenuTitle => 'Филтриране на резултатите';

  @override
  String get channelSearchFilterFromLabel => 'От конкретен човек';

  @override
  String get channelSearchFilterMentionsLabel => 'Споменава конкретен човек';

  @override
  String get channelSearchFilterHasLabel =>
      'Съдържа връзка, файл или вграждане';

  @override
  String get channelSearchFilterInLabel => 'В конкретен канал';

  @override
  String get channelSearchFilterDuringLabel => 'Изпратено на дата';

  @override
  String get channelSearchFilterBeforeLabel => 'Изпратено преди дата';

  @override
  String get channelSearchFilterAfterLabel => 'Изпратено след дата';

  @override
  String get channelSearchFilterPinnedLabel => 'Закачено или незакачено';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'По тип автор';

  @override
  String get channelSearchDateToday => 'Днес';

  @override
  String get channelSearchDateYesterday => 'Вчера';

  @override
  String get channelSearchTabMessages => 'Съобщения';

  @override
  String get channelSearchTabImages => 'Изображения';

  @override
  String get channelSearchTabPins => 'Закачени';

  @override
  String get channelSearchTabLinks => 'Линкове';

  @override
  String get channelSearchTabFiles => 'Файлове';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'потребител';

  @override
  String get channelHeaderSearchFilterDescMentions => 'потребител';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'връзка, вграждане, изображение, видео, звук, файл, стикер, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'дата или период от време';

  @override
  String get channelHeaderSearchFilterDescOn => 'дата или период от време';

  @override
  String get channelHeaderSearchFilterDescDuring => 'дата или период от време';

  @override
  String get channelHeaderSearchFilterDescAfter => 'дата или период от време';

  @override
  String get channelHeaderSearchFilterDescIn => 'канал';

  @override
  String get channelHeaderSearchFilterDescPinned => 'вярно или невярно';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'потребител, бот или уебхук';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'хост, например example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'част от името на прикачен файл';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'файлово разширение, напр. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'време или уместност';

  @override
  String get channelHeaderSearchFilterDescOrder => 'възх. или низх';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString резултата',
      one: '$countString резултат',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Филтриране по потребител';

  @override
  String get channelDetailsSearchFilterByContent => 'Филтриране по съдържание';

  @override
  String get channelDetailsSearchSortBy => 'Сортиране на резултатите по';

  @override
  String get channelDetailsSearchIn => 'Търсене в';

  @override
  String get channelDetailsSearchEmptyTitle => 'Търсене в този разговор';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Въведете текст, автор или филтър за съдържание, за да намерите съобщения.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Съобщенията се индексират';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Опитайте отново скоро, след като търсенето завърши индексирането на този обхват.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Няма резултати';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Опитайте различни термини за търсене или филтри.';

  @override
  String get channelDetailsMembersOnline => 'Онлайн';

  @override
  String get channelDetailsMembersOffline => 'Офлайн';

  @override
  String get channelDetailsMemberYou => 'Ти';

  @override
  String get channelDetailsSearchUsersHint => 'Търсене на потребители';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Въведете, за да търсите членове';

  @override
  String get channelDetailsSearchUsersEmpty => 'Няма намерени потребители';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'Няма налични потребители';

  @override
  String get channelDetailsDone => 'Готово';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Покажи съобщения, които съдържат:';

  @override
  String get channelDetailsRetry => 'Опитай отново';

  @override
  String get channelDetailsPinnedMessageTitle => 'Закачено съобщение';

  @override
  String get channelDetailsSearchResultTitle => 'Резултат от търсене';

  @override
  String get channelDetailsJumpToMessage => 'Към съобщението';

  @override
  String get channelDetailsUnpinMessage => 'Откачи съобщението';

  @override
  String get channelDetailsCopyMessageLink => 'Копирай линка към съобщението';

  @override
  String get channelDetailsCopyMessageId => 'Копирай ID на съобщението';

  @override
  String get channelDetailsMessageUnpinned => 'Съобщението е откачено';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Текуща общност';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Текущо DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Всички общности';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Само всички DM';

  @override
  String get channelDetailsSearchScopeAllDms => 'Всички DM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => 'Само отворените DM';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Отворени DM';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Всички DM + общности';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Отворени DM + общности';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Търсене само в текущата общност';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Търсене само в текущото DM';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Във всички общности, в които участваш в момента';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Само във всички твои DM досега';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Във всички твои DM досега';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Във всички отворени директни съобщения само';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Във всички отворени разговори с хора';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Във всички лични чатове, в които някога си бил + всички общности, в които си в момента';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Във всички отворени лични съобщения + всички общности, в които участваш';

  @override
  String get channelDetailsSearchSortNewest => 'Първо най-новите';

  @override
  String get channelDetailsSearchSortOldest => 'Първо най-старите';

  @override
  String get channelDetailsSearchSortRelevance => 'Най-подходящи';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Показване на най-новите съобщения първо';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Показване на най-старите съобщения първо';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Показване на най-подходящите съобщения първо';

  @override
  String get channelDetailsSearchContentImage => 'Качване на изображение';

  @override
  String get channelDetailsSearchContentVideo => 'Качване на видео';

  @override
  String get channelDetailsSearchContentAudio => 'Качване на аудио';

  @override
  String get channelDetailsSearchContentFile => 'Качване на файл';

  @override
  String get channelDetailsSearchContentLink => 'Линк';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Визуализация на линк или вграден елемент';

  @override
  String get channelDetailsSearchContentSticker => 'Стикер';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Само качени изображения';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Само качени видеоклипове';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Само качени аудиофайлове';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Всеки качен прикачен файл';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Въведен URL адрес в текста на съобщението';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Разпознати визуализации на линкове и вградени елементи, а не качени файлове';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Стикер, прикачен към съобщението';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count типа';
  }

  @override
  String get personalNotesTitle => 'Лични бележки';

  @override
  String get personalNotesSubtitle =>
      'Твоето лично пространство за мисли и напомняния';

  @override
  String groupDmWelcome(String displayName) {
    return 'Добре дошли в $displayName. Добавете приятели, за да стартирате групата.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Редактиране на групата';

  @override
  String get groupDmWelcomeAddFriends => 'Добавяне на приятели в групата';

  @override
  String get dmGroupInvites => 'Покани';

  @override
  String get groupDmEditTitle => 'Редактиране на групата';

  @override
  String get groupDmGroupName => 'Име на групата';

  @override
  String get groupDmMyGroup => 'Моята група';

  @override
  String get groupDmGroupNameMaxLength =>
      'Името на групата не може да надвишава 100 знака';

  @override
  String get groupDmGroupIcon => 'Икона на групата';

  @override
  String get groupDmUploadIcon => 'Качване на икона';

  @override
  String get groupDmChangeIcon => 'Смяна на икона';

  @override
  String get groupDmRemoveIcon => 'Премахване на икона';

  @override
  String get groupDmUpdated => 'Групата е актуализирана';

  @override
  String get groupDmUpdateFailed =>
      'Не успях да обновя групата. Опитай отново.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Анимираните икони не се поддържат. Използвай статично изображение.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Анимираните икони не се поддържат';

  @override
  String get groupDmIconFileTooLargeTitle => 'Файлът с иконата е твърде голям';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Иконата на файла е твърде голяма. Изберете файл, по-малък от $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Неподдържан формат на иконата';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Неподдържан тип файл.';

  @override
  String get groupDmInvalidImage => 'Невалидно изображение';

  @override
  String get groupDmInvalidImageBody =>
      'Изображението е невалидно. Опитай друго.';

  @override
  String get groupDmAddFriends => 'Добавяне';

  @override
  String get groupDmOrSendInvite => 'или изпрати покана на приятел:';

  @override
  String get groupDmGenerateInviteLink => 'Генериране на линк за покана';

  @override
  String get groupDmCreateInvite => 'Създаване';

  @override
  String get groupDmInviteExpires24Hours => 'Поканата ти изтича след 24 часа';

  @override
  String get groupDmAddFriendFailed =>
      'Този приятел не можа да бъде добавен към групата. Опитай отново.';

  @override
  String get groupDmGroupFull =>
      'Тази група е пълна. Премахни някого, преди да добавиш още хора.';

  @override
  String get groupDmRateLimited =>
      'Действаш твърде бързо. Изчакай малко и опитай отново.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Не успяхме да генерираме линк за покана. Опитай отново.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Не успяхме да създадем връзка за покана. Моля, опитайте отново.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Нямате разрешение да създавате покана в този канал.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Общността е достигнала лимита за покани.';

  @override
  String get groupDmCopyInviteFailed => 'Неуспешно копиране на линка за покана';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Само собственикът на групата може да управлява покани.';

  @override
  String get groupDmNoInvitesCreated => 'Няма създадени покани';

  @override
  String get groupDmLoadingInvites => 'Зареждане на покани...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Неуспешно зареждане на поканите. Опитай отново.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Да отмениш ли тази покана? Действието е необратимо.';

  @override
  String get groupDmInviteRevoked => 'Поканата е оттеглена';

  @override
  String get groupDmRemoveFromGroup => 'Премахване от групата';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Да се премахне ли $userName от групата?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Премахване';

  @override
  String get groupDmRemovedFromGroup => 'Премахнат от групата';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName все още е в групата. Опитай отново след малко.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Създадено от $name. Изтича след $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Това е началото на $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Изпрати съобщение на себе си';

  @override
  String channelComposerHint(String channelName) {
    return 'Съобщение в #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Съобщение до @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Съобщение до $groupName';
  }

  @override
  String get groupDmComposerHint => 'Група съобщения';

  @override
  String get composerHint => 'Изпрати съобщение';

  @override
  String get composerOpenExpressionPicker => 'Отвори избор на емотикони';

  @override
  String get composerShowKeyboard => 'Покажи клавиатурата';

  @override
  String get composerCloseAttachmentPanel =>
      'Затвори селектора за прикачени файлове';

  @override
  String get composerSendMessage => 'Изпрати съобщението';

  @override
  String get chatAttachmentPanelPhotos => 'Снимки';

  @override
  String get chatAttachmentPanelFiles => 'Файлове';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Необходим е достъп до фотоалбума';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Разрешете достъп до фотоалбума, за да разглеждате и прикачвате скорошни снимки и видеоклипове.';

  @override
  String get chatAttachmentLibraryPermissionSettings =>
      'Отваряне на настройките';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Тук се показват само снимките и видеоклиповете, които си избрал да споделиш.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Управление';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', изпращане';

  @override
  String get messageAccessibilityFailedSuffix => ', не успя да се изпрати';

  @override
  String get messageAccessibilityAttachmentSummary => 'прикачен файл';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count прикачени файла';
  }

  @override
  String get messageAccessibilityImageSummary => 'изображение';

  @override
  String get messageAccessibilityVideoSummary => 'видео';

  @override
  String get messageAccessibilityAudioSummary => 'аудио файл';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'стикер $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'файл $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'прикачен файл със спойлер';

  @override
  String get messageAccessibilityEmbedSummary => 'вграждане';

  @override
  String get messageAccessibilityEmptySummary => 'съобщение';

  @override
  String get personalNotesPrivateSpace => 'Твоето лично пространство';

  @override
  String get purgePersonalNotes => 'Изчистване на личните бележки';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Това ще изтрие завинаги всяко съобщение и прикачен файл от личните ви бележки. Това действие не може да бъде отменено.';

  @override
  String get purgePersonalNotesConfirmButton => 'Изчистване';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Изтрити $count съобщения от лични бележки';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'Личните бележки вече са празни';

  @override
  String get purgePersonalNotesFailed =>
      'Не успяхме да изчистим личните бележки';

  @override
  String get userSettingsGroupYourAccount => 'Вашият профил';

  @override
  String get userSettingsGroupBilling => 'Плащане';

  @override
  String get userSettingsGroupApplication => 'Приложение';

  @override
  String get userSettingsGroupDeveloper => 'Разработчик';

  @override
  String get userSettingsGroupStaffOnly => 'Само за екипа';

  @override
  String get userSettingsSearchPlaceholder => 'Търсене на настройки...';

  @override
  String get userSettingsSearchClear => 'Изчистване на търсенето';

  @override
  String get userSettingsSearchNoResults => 'Няма намерени настройки';

  @override
  String get userSettingsCopyLinkToSection => 'Копирай линка към секцията';

  @override
  String get userSettingsCopyLinkToPage => 'Копирай линка към страницата';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Страница $productName';
  }

  @override
  String get userSettingsNavProfile => 'Профил';

  @override
  String get userSettingsNavSecurityLogin => 'Сигурност и влизане';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Подаръци';

  @override
  String get giftSettingsClaimAccountTitle => 'Заяви акаунта си';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Поискай акаунта си, за да осребриш или управляваш кодове за подаръци Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Осребряване на подарък';

  @override
  String get giftSettingsRedeemDescription =>
      'Въведете код за подарък, за да осребрите Plutonium за вашия акаунт.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Въведи код за подарък…';

  @override
  String get giftSettingsRedeemButton => 'Осребряване';

  @override
  String get giftSettingsRedeemSuccess =>
      'Подаръкът е успешно осребрен. Насладете се на Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Закупени подаръци';

  @override
  String get giftSettingsPurchasedDescription =>
      'Управлявайте закупените си кодове за подарък Plutonium. Споделете URL адреса на подаръка с някого специален или го осребрете за себе си!';

  @override
  String get giftSettingsEmptyTitle => 'Все още няма подаръци';

  @override
  String get giftSettingsEmptyDescription =>
      'Купете Plutonium подарък от раздела Plutonium, за да го споделите с приятели.';

  @override
  String get giftSettingsGoToPlutonium => 'Отиди в Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Неуспешно зареждане на инвентара с подаръци';

  @override
  String get giftSettingsLoadFailedDescription => 'Опитай отново по-късно.';

  @override
  String get giftSettingsTryAgain => 'Опитай отново';

  @override
  String get giftSettingsGiftUrl => 'URL адрес на подаръка';

  @override
  String get giftSettingsCopy => 'Копирай';

  @override
  String get giftSettingsCopied => 'Копирано';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Закупен $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Получено на $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Получено от $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Този подарък е осребрен';

  @override
  String get giftSettingsRedeemForYourself => 'Осребри за себе си';

  @override
  String get giftSettingsShareWithFriend => 'Сподели с приятел';

  @override
  String get premiumPlutoniumTagline =>
      'Отключи по-високи лимити и ексклузивни функции, докато подкрепяш независима комуникационна платформа.';

  @override
  String get premiumPurchaseMode => 'Режим на покупка';

  @override
  String get premiumForMe => 'За мен';

  @override
  String get premiumAsAGift => 'Като подарък';

  @override
  String get premiumMonthly => 'Месечно';

  @override
  String get premiumYearly => 'Годишно';

  @override
  String get premiumPerMonth => 'на месец';

  @override
  String get premiumPerYear => 'на година';

  @override
  String get premiumOneTimePurchase => 'еднократна покупка';

  @override
  String get premiumSave17 => 'Спести 17%';

  @override
  String get premiumUpgradeNow => 'Надгради сега';

  @override
  String get premiumBuyGift => 'Купи подарък';

  @override
  String get premiumOneYearGift => 'Подарък за 1 година';

  @override
  String get premiumOneMonthGift => 'Подарък за 1 месец';

  @override
  String get premiumScrollPrompt =>
      'Превъртете надолу, за да видите всички предимства на Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Безплатно срещу Plutonium';

  @override
  String get premiumFreeColumn => 'Безплатно';

  @override
  String get premiumGiftSectionTitle => 'Подарете Plutonium';

  @override
  String get premiumGiftSectionDescription =>
      'Сподели Plutonium изживяването с приятелите си, като закупиш подаръчен абонамент.';

  @override
  String get premiumGiftBannerOne =>
      'Имаш нов код за подарък, който те очаква!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Имате $count нови кода за подаръци, които ви очакват!';
  }

  @override
  String get premiumViewGifts => 'Преглед на подаръците';

  @override
  String get premiumReadyToUpgrade => 'Готов ли си за надграждане?';

  @override
  String get premiumReadyToBuyGift => 'Готов ли си да купиш подарък?';

  @override
  String get premiumManageSubscription => 'Управление на абонамента';

  @override
  String get premiumRedeemGiftCode => 'Осребряване на код за подарък';

  @override
  String get premiumGiftBadge => 'Подарък';

  @override
  String get premiumCancelSubscriptionTitle => 'Да откажеш ли абонамента?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Запазваш предимствата си до следващата дата на подновяване, след което имаш 3-дневен гратисен период, за да се абонираш отново и да запазиш историята си като абонат.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Отказ от абонамент';

  @override
  String get premiumPurchaseHistoryTitle => 'История на покупките';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Вашите скорошни фактури. За да промените начина на плащане на абонамента си, добавете или изберете такъв в портала за фактуриране и го направете основен.';

  @override
  String get premiumManagePaymentMethods => 'Управление на методите за плащане';

  @override
  String get premiumSelfServeRefundButton =>
      'Възстановяване на последната покупка';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'С покупката приемаш <terms>Условията за ползване</terms> и <privacy>Политиката за поверителност</privacy>.',
      'terms': 'С покупката приемаш <terms>Условията за ползване</terms>.',
      'other':
          'С покупката приемаш <privacy>Политиката за поверителност</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'С покупката си прие <terms>Условията за ползване</terms> и <privacy>Политиката за поверителност</privacy>.',
      'terms': 'С покупката си прие <terms>Условията за ползване</terms>.',
      'other':
          'С покупката си прие <privacy>Политиката за поверителност</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Общи условия</terms> и <privacy>Политика за поверителност</privacy>',
      'terms': '<terms>Общи условия</terms>',
      'other': '<privacy>Политика за поверителност</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Активно до $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Анулиране';

  @override
  String premiumCancelsOn(String date) {
    return 'Анулиране на $date. Предимствата остават активни дотогава.';
  }

  @override
  String get premiumReactivateSubscription => 'Активиране отново';

  @override
  String premiumGiftedUntil(String date) {
    return 'Подарено до $date. Не се подновява автоматично.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Времето на подаръка ви изтече. Абонирайте се, за да запазите Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Ще бъдете таксувани сега. Остатъчното ви безплатно време ще бъде добавено след платената ви услуга, така че няма да загубите нищо.';

  @override
  String get premiumComparisonFeatureColumn => 'Функция';

  @override
  String get premiumDisclaimerRefund =>
      'Възстановяване на суми със самообслужване до 3 дни след плащането, веднъж на всеки 30 дни. Възстановяването на сумата за абонамент го анулира. Купувачите от ЕС/ЕИП се отказват от 14-дневното право на отказ при плащането, за да получат незабавен достъп до съдържанието. Използвай бутона за възстановяване в приложението вместо оспорване на трансакция. Оспорванията могат трайно да ограничат акаунта ти. Stripe обработва плащането сигурно. Никога не виждаме пълния номер на картата ти.';

  @override
  String get premiumTermsOfService => 'Общи условия';

  @override
  String get premiumPrivacyPolicy => 'Политика за поверителност';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Неуспешно стартиране на плащането';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Нещо се обърка при стартирането на плащането. Опитай отново след малко.';

  @override
  String get premiumPlanUnavailable =>
      'Този план не е наличен. Свържи се с поддръжката.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Този план не е наличен. Свържи се с администраторите на тази инстанция.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Цените в тази версия на приложението са малко по-високи, защото $percent от всяко плащане отиват за разходите по разпространението му.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Завършване на плащането';

  @override
  String get premiumCompletePaymentBody =>
      'Сега ще бъдете пренасочени към Stripe, за да завършите плащането. Върнете се във Fluxer, след като сте готови.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Избери начин на плащане';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Платете с Pix автоматично, за да разрешите повтарящи се такси директно от вашата бразилска банка. Или изберете използване на карта, за да въведете кредитна карта на следващия екран на Stripe.';

  @override
  String get premiumUsePix => 'Използвай Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Платете с UPI, за да настроите съвместим с RBI електронен мандат от вашата индийска банка. Или изберете „Използване на карта“, за да въведете кредитна карта на следващия екран на Stripe.';

  @override
  String get premiumUseUpi => 'Използвай UPI';

  @override
  String get premiumUseCard => 'Използвай карта';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Неуспешно отваряне на портала за плащане';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Нещо се обърка при отварянето на портала за таксуване. Опитай отново след малко.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Вече си Визионер';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Визионер вече включва постоянен достъп, така че не е необходим абонамент с периодично плащане. Все още можеш да купуваш подаръци за други.';

  @override
  String get premiumExistingSubscriptionTitle => 'Вече имаш абонамент';

  @override
  String get premiumExistingSubscriptionBody =>
      'Открихме съществуващ абонамент за Fluxer Plutonium за този акаунт. Управлявайте го в защитения портал за плащания, за да актуализирате данните за плащане или да проверите статуса на подновяване. Ако току-що сте платили, изчакайте минута и отворете отново тази страница.';

  @override
  String get premiumPurchasesDisabledTitle => 'Покупките не са достъпни';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Покупки са деактивирани за този акаунт. Свържете се с $supportEmail, ако смятате, че това е грешка.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Покупки са деактивирани за този акаунт. Свържете се с администраторите на тази инстанция, ако смятате, че това е грешка.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Поискай акаунта си, за да закупиш Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Трябва да потвърдите имейла си, преди да можете да закупите Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Общности';

  @override
  String get premiumPerkMessageCharacterLimit =>
      'Лимит на знаците в съобщението';

  @override
  String get premiumPerkBookmarkedMessages => 'Съобщения в отметки';

  @override
  String get premiumPerkFileUploadSize => 'Размер на качваните файлове';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Използване на анимирани емоджита';

  @override
  String get premiumPerkVideoQuality => 'Качество на видеото';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Анимирани аватари и банери на профили';

  @override
  String get premiumPerkEarlyAccess => 'Ранен достъп до нови функции';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'До 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly или $yearly';
  }

  @override
  String get storePlutoniumMonthSuffix => '/мес.';

  @override
  String get storePlutoniumYearSuffix => '/год.';

  @override
  String get storePlutoniumPriceOr => 'или';

  @override
  String get storePlutoniumEmojiTitle => 'Вашите емоджита, навсякъде';

  @override
  String get storePlutoniumEmojiBody =>
      'Използвайте персонализирани емоджита и стикери от всяка ваша общност във всеки чат и общност, в която членувате.';

  @override
  String get storePlutoniumProfileTitle => 'Профил, който се откроява';

  @override
  String get storePlutoniumProfileBody =>
      'Вземете анимиран аватар и банер, значка за абонат, желания от вас четирицифрен таг след потребителското си име* и отделен профил за всяка общност.';

  @override
  String get storePlutoniumFilesTitle => 'Изпращайте файлове до 500 MB';

  @override
  String get storePlutoniumFilesBody =>
      'Споделяйте пълнометражни видеоклипове и големи файлове, без да ги свивате предварително. Безплатните акаунти могат да изпращат до 25 MB.';

  @override
  String get storePlutoniumStreamTitle => 'Стриймвай в 4K при 60 FPS';

  @override
  String get storePlutoniumStreamBody =>
      'Споделяйте екрана или камерата си в резолюция до 4K при 60 кадъра в секунда. Безплатните акаунти стриймват до 720p при 30.';

  @override
  String get storePlutoniumStreamTitleIos => 'Стриймвай с по-високо качество';

  @override
  String get storePlutoniumStreamBodyIos =>
      'Споделяй екрана или камерата си до 1080p при 60 кадъра в секунда в приложението и до 4K при 60 в настолното приложение. Безплатните акаунти стриймват до 720p при 30.';

  @override
  String get storePlutoniumManageHeading => 'Твоят абонамент';

  @override
  String get storePlutoniumCompareTitle => 'Сравнете безплатния и Plutonium';

  @override
  String get storePlutoniumCompareMobileNote =>
      'Не всички от тези функции са налични в мобилното приложение. Някои са достъпни само на компютър.';

  @override
  String get storePlutoniumNotAvailable => 'Не е налично';

  @override
  String get storePlutoniumAvailable => 'Налична';

  @override
  String get storePlutoniumCompareTag =>
      'Изберете 4-цифреното число след потребителското си име*';

  @override
  String get storePlutoniumCompareProfile => 'Отделен профил за всяка общност';

  @override
  String get storePlutoniumCompareBadge => 'Значка на абонат в профила ви';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Фонове за видеообаждания, които можете да запазвате';

  @override
  String get storePlutoniumCompareCommunities =>
      'Общности, към които можете да се присъедините';

  @override
  String get storePlutoniumCompareCharacters => 'Символи в едно съобщение';

  @override
  String get storePlutoniumCompareBookmarks =>
      'Съобщения, които можете да запазите';

  @override
  String get storePlutoniumCompareUpload =>
      'Най-големият файл, който можете да качите';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Медийни елементи, които можете да запазите за по-късно';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Използвайте анимирани емоджита в съобщенията';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Използвайте персонализирани емоджита и стикери във всяка общност';

  @override
  String get storePlutoniumCompareVideo =>
      'Качество на видео разговори и споделяне на екран';

  @override
  String get storePlutoniumCompareAvatar =>
      'Анимиран аватар и банер на профила';

  @override
  String get storePlutoniumCompareEarlyAccess => 'Ранен достъп до нови функции';

  @override
  String get storePlutoniumCompareThemes =>
      'Персонализирани теми за приложението';

  @override
  String get storePlutoniumVideoFree => 'До 720p при 30 FPS';

  @override
  String get storePlutoniumVideoPlutonium => 'До 4K при 60 FPS';

  @override
  String get storePlutoniumVideoPlutoniumIos =>
      'До 1080p при 60 FPS в приложението, до 4K при 60 FPS на компютър';

  @override
  String get storePlutoniumTagFootnote =>
      'Можете да изберете само таг, който никой друг със същото потребителско име вече няма. Потребителските имена не правят разлика между малки и главни букви, така че Mina#4821 и mina#4821 се броят за едно и също. Тагът #0000 е запазен за членове на Fluxer Visionary.';

  @override
  String get storePlutoniumTagFootnoteIos =>
      'Можеш да избереш само таг, който никой друг със същото потребителско име още няма. Потребителските имена не правят разлика между главни и малки букви, така че Mina#4821 и mina#4821 се смятат за едно и също.';

  @override
  String get storePlutoniumLearnVisionary => 'Научете повече за Visionary.';

  @override
  String get storePlutoniumDonatePrompt =>
      'Искате само да подкрепите разработката на Fluxer с отворен код? ';

  @override
  String get storePlutoniumDonateLink => 'Дарете вместо това.';

  @override
  String get storePlutoniumHighlightsLead =>
      'Абонаментът финансира Fluxer и отключва';

  @override
  String get storePlutoniumHighlightEmoji =>
      'Персонализирани емоджита и стикери във всеки чат';

  @override
  String get storePlutoniumHighlightProfile =>
      'Анимиран профил, значка и избран 4-цифрен номер';

  @override
  String get storePlutoniumHighlightFiles => 'Качвания до 500 MB';

  @override
  String get storePlutoniumHighlightMessages =>
      'Изпращайте съобщения до 4000 знака';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Отделен профил за всяка общност';

  @override
  String get storePlutoniumHighlightsMore => 'И още';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Автоматично се подновява през Google Play, докато не го анулирате.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Автоматично се подновява през App Store, докато не го анулирате.';

  @override
  String get storePlutoniumAppleEula =>
      'Стандартните условия за ползване на Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Възстановяване на покупките';

  @override
  String get storePlutoniumRestoreDone =>
      'Абонаментът ти за Plutonium е възстановен.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Няма абонамент за Plutonium за възстановяване за този Apple Account.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Покупките не можаха да бъдат възстановени. Опитай отново след малко.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Вече имате абонамент за Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account на това устройство вече плаща за Plutonium на друг акаунт във Fluxer.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium не беше добавен';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store потвърди покупката ти, но Plutonium не можа да бъде добавен към този акаунт. Докосни „Възстановяване на покупките“, за да опиташ отново, или се свържи с поддръжката, ако пак не работи.';

  @override
  String storePlutoniumSavePercent(int percent) {
    return 'Спести $percent%';
  }

  @override
  String get storePlutoniumWaiting =>
      'Покупката е получена. Plutonium ще се покаже тук, след като се активира.';

  @override
  String get storePlutoniumApprovalPending =>
      'Покупката ти чака одобрение. Plutonium ще бъде добавен към акаунта ти, след като бъде одобрена.';

  @override
  String get storePlutoniumLoadFailed =>
      'Плановете за Plutonium не можаха да се заредят. Провери връзката си и опитай отново.';

  @override
  String get storePlutoniumRetry => 'Опитай отново';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary вече включва постоянен достъп, така че не е необходим повтарящ се абонамент.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Табло за поверителност';

  @override
  String get userSettingsNavAuthorizedApps => 'Оторизирани приложения';

  @override
  String get userSettingsNavBlockedUsers => 'Блокирани потребители';

  @override
  String get userSettingsNavLinkedDevices => 'Свързани устройства';

  @override
  String get userSettingsNavConnections => 'Връзки';

  @override
  String get userSettingsNavLookAndFeel => 'Визия и усещане';

  @override
  String get userSettingsNavAccessibility => 'Достъпност';

  @override
  String get userSettingsNavChat => 'Чат';

  @override
  String get userSettingsNavAudioAndVideo => 'Аудио и видео';

  @override
  String get userSettingsNavShortcuts => 'Клавишни комбинации';

  @override
  String get audioAndVideoAudioSectionTitle => 'Аудио';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Настройте микрофона, високоговорителите и обработката на гласа си.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Видео';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Настройте качеството на вашата камера и споделяне на екрана.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Поведение по време на разговор';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Контролирайте подканите за потвърждение по време на гласови и видео разговори.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Входно устройство';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Изходно устройство';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'По подразбиране';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Използвай високоговорител';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Когато е изключено, аудиото се възпроизвежда през слушалката или свързаните слушалки.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Сила на входния звук';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Сила на изходния звук';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Обработка на глас';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Фокусиран глас';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Препоръчително. Изчиства звука от микрофона ти за ясна реч.';

  @override
  String get audioAndVideoDirectInputLabel => 'Директен вход';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Изпраща звука ти без промени. Най-добре е, ако използваш външен аудио софтуер.';

  @override
  String get audioAndVideoCustomProfileLabel => 'По избор';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Настрой всяка опция ръчно: потискане на шума, потискане на ехото и усилване.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Потискане на шума';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Няма';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Потискане на ехото';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Автоматичен контрол на усилването';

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
  String get audioAndVideoMicTestSectionTitle => 'Тест на микрофон';

  @override
  String get audioAndVideoMicTestStartLabel =>
      'Стартиране на тест на микрофона';

  @override
  String get audioAndVideoMicTestStopLabel => 'Спиране на теста на микрофона';

  @override
  String get audioAndVideoCameraLabel => 'Камера';

  @override
  String get audioAndVideoMirrorCameraLabel =>
      'Огледално изображение на камерата';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Качество на камерата';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Качество на споделяне на екрана';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Кадрова честота';

  @override
  String get audioAndVideoFrameRate15Label => '15 кадъра/сек';

  @override
  String get audioAndVideoFrameRate30Label => '30 кадъра/сек';

  @override
  String get audioAndVideoFrameRate60Label => '60 кадъра в секунда';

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
      'Не питай, когато скривам камерата си';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Не питай, когато скривам споделянето на екрана си';

  @override
  String get userSettingsNavNotifications => 'Известия';

  @override
  String get notificationsGeneralSectionTitle => 'Общи';

  @override
  String get notificationsEnableNotificationsLabel => 'Включване на известията';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Получавай известия, когато получаваш съобщения. Може да се наложи да разрешиш известията за $productName в настройките на устройството си. За настройки за отделен канал или общност отвори настройките за известия от менюто на общността.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Включване на известия на работния плот';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Използва центъра за известия на операционната система. За настройки за отделен канал или общност щракни с десния бутон върху иконата на общността и отвори настройките за известия.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Време на неактивност преди push известия';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName избягва да изпраща push известия до мобилните ти устройства, докато си пред компютъра. Избери колко време трябва да си неактивен на компютъра, преди да получаваш push известия.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute минута';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes минути';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Предпочитания за споменаване';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Предпочитания за споменаване при отговор';

  @override
  String get notificationsMentionNoPreferenceName => 'Без предпочитания';

  @override
  String get notificationsMentionNoPreferenceDescription =>
      'Зачитане на намерението на подателя, без предупреждение при включване/изключване на споменаването с @';

  @override
  String get notificationsMentionPreferMentionName =>
      'Предпочитам @споменаване';

  @override
  String get notificationsMentionPreferMentionDescription =>
      'По подразбиране отговорите те @споменават, а изпращачът получава предупреждение, ако изключи споменаването';

  @override
  String get notificationsMentionPreferNoMentionName =>
      'Предпочитам без @споменаване';

  @override
  String get notificationsMentionPreferNoMentionDescription =>
      'По подразбиране отговорите пропускат @споменаването, а изпращачът получава предупреждение, ако го включи';

  @override
  String get notificationsTtsSectionTitle => 'Известия с текст към говор';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Включване на възпроизвеждането на говор с /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Нека /tts прочете съобщението ти на глас. Изключването на настройката запазва тези команди като обикновен текст.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Регулирайте скоростта на възпроизвеждане в ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Достъпност';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Автоматично четене на съобщения';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Преобразува входящото съдържание в говор, независимо дали идва от /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Всеки канал';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Всяко входящо съобщение да се произнася, независимо кой канал е отворен.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Само в активния канал';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Чете само канала, който гледаш. Четенето те следва между каналите.';

  @override
  String get notificationsTtsModeNeverName => 'Никога автоматично';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Не чете нищо, освен ако някой не пусне /tts ръчно.';

  @override
  String get notificationsTtsModeAriaLabel =>
      'Прочитане на всички съобщения на глас';

  @override
  String get notificationsSoundsSectionTitle => 'Звуци';

  @override
  String get notificationsMasterVolumeLabel => 'Обща сила на звука';

  @override
  String get notificationsMasterVolumeDescription =>
      'Задава нивото на всеки звуков ефект. Настройките за отделни звуци игнорират това.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Възстановяване на силата на звука по подразбиране';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Изключване на всички звуци за известия';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Съществуващите ти настройки за звук на известията ще бъдат запазени.';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Покажи повече звукови ефекти';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Покажи по-малко звукови ефекти';

  @override
  String get notificationsPreviewSound => 'Преглед на звука';

  @override
  String get notificationsPerSoundVolumeTitle =>
      'Сила на звука за отделни звуци';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Задай персонализирана сила на звука за отделни звуци. Звуците без персонализирана настройка следват общата сила на звука.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Активни персонализирани настройки за силата на звука: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Следване на основния • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Нулиране на $label до общата сила на звука';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Нулиране на всички персонализирани настройки';

  @override
  String notificationsMuteSound(String label) {
    return 'Изключване на звука за $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Включване на звука за $label';
  }

  @override
  String get notificationsSoundMessage => 'Известия за съобщения в общности';

  @override
  String get notificationsSoundDirectMessage =>
      'Известия за директни съобщения';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Известия за съобщения от текущия канал';

  @override
  String get notificationsSoundMute => 'Изключване на микрофона в гласов чат';

  @override
  String get notificationsSoundUnmute => 'Включване на микрофона в гласов чат';

  @override
  String get notificationsSoundDeaf => 'Изключване на звука в гласов чат';

  @override
  String get notificationsSoundUndeaf => 'Включване на звука в гласов чат';

  @override
  String get notificationsSoundUserJoin =>
      'Потребител се присъединява към канала';

  @override
  String get notificationsSoundUserLeave => 'Потребител напуска канала';

  @override
  String get notificationsSoundUserMove => 'Потребителят премести канала';

  @override
  String get notificationsSoundViewerJoin =>
      'Зрител се присъединява към потока';

  @override
  String get notificationsSoundViewerLeave => 'Зрител напуска потока';

  @override
  String get notificationsSoundVoiceDisconnect =>
      'Гласовата връзка е прекъсната';

  @override
  String get notificationsSoundIncomingRing => 'Входящо повикване';

  @override
  String get notificationsSoundCameraOn => 'Камерата е включена';

  @override
  String get notificationsSoundCameraOff => 'Камерата е изключена';

  @override
  String get notificationsSoundScreenShareStart =>
      'Споделянето на екрана започва';

  @override
  String get notificationsSoundScreenShareStop => 'Споделянето на екрана спира';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Не успяхме да актуализираме времето за изчакване на push известията. Опитайте отново.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Не успях да актуализирам предпочитанията за споменаване. Опитайте отново.';

  @override
  String get notificationsPermissionDeniedTitle => 'Известията са блокирани';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Не успяхме да активираме известията. Разрешете разрешения за известия, за да продължите.';

  @override
  String get notificationsPushDeliveryProviderLabel =>
      'Доставчик на push известия';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Дистрибутор';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Не е избран';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Избор на дистрибутор';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Промяна на дистрибутора на push известия';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Шлюз';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow this app to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Препредаване Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Използва се';

  @override
  String get notificationsPushDeliveryRelayOff => 'Изкл';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Не се използва';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Препредаване на push известия';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider доставя push известия само през собствената си услуга, затова известията за това устройство минават през препредаването на Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Използване на push препредаването на Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Изключването премахва push регистрацията на това устройство и то спира да получава push известия.';

  @override
  String get pushRelayConsentTitle => 'Препредаване на push известия';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider доставя push известия само през собствената си услуга, затова известията за това устройство минават през препредаването на Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Приемете ';

  @override
  String get pushRelayConsentNoticeLink =>
      'декларацията за поверителност на push препредаването';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ', за да включите push известията на това устройство. Приемането е нужно само веднъж на устройство.';

  @override
  String get pushRelayConsentAgree => 'Приемам и продължавам';

  @override
  String get pushRelayConsentDecline => 'Не сега';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Език и време';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Език на интерфейса';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Изберете езика, който ще се използва в цялото приложение';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Формат на часа';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Избери как да се показват часовете в приложението';

  @override
  String get languageAndTimeTimeFormatSelectionLabel =>
      'Избор на формат за час';

  @override
  String get languageAndTimeTimeFormatAuto => 'Автоматично';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-часов';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-часов';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Час според езика на приложението: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Час според настройките на системата: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Използване на езиковите настройки на системата за формат на часа';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Неуспешно обновяване на формата за час';

  @override
  String get userSettingsNavDefaultApps => 'Приложения по подразбиране';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Уеб браузър';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Изберете кой браузър да се отваря, когато докоснете връзка.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Ако дадено приложение е инсталирано за даден сайт, връзките ще се отварят първо в него.';

  @override
  String get defaultAppsWebBrowserInApp => 'Вграден браузър';

  @override
  String get defaultAppsWebBrowserExternal => 'Външен браузър';

  @override
  String get userSettingsNavAppIcon => 'Икона на приложението';

  @override
  String get appIconSectionTitle => 'Икона на приложението';

  @override
  String get appIconSectionDescription =>
      'Изберете коя икона да се показва на началния ви екран.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Избери коя икона да се показва на началния ти екран. Смяната на иконата рестартира приложението.';

  @override
  String get appIconAndroidChangeTitle => 'Смяна на иконата на приложението?';

  @override
  String appIconAndroidChangeDescription(String productName) {
    return '$productName will restart to apply the new home screen icon.';
  }

  @override
  String get appIconAndroidChangeConfirm => 'Смяна на икона';

  @override
  String get appIconOptionDefault => 'По подразбиране';

  @override
  String get appIconOptionStarfield => 'Звездно поле';

  @override
  String get appIconOptionSweden => 'Швеция';

  @override
  String get appIconOptionGreyscale => 'Сиви тонове';

  @override
  String get appIconOptionRainbow => 'Дъга';

  @override
  String get appIconOptionWaves => 'Вълни';

  @override
  String get appIconOptionChromaticAberration => 'Хроматична аберация';

  @override
  String get appIconOptionDefaultBrutalist => 'Бруталистична';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Бруталистична в сиви тонове';

  @override
  String get appIconUnsupported =>
      'Смяната на иконата на приложението не е налична на това устройство.';

  @override
  String get userSettingsNavAdvanced => 'Разширени';

  @override
  String get advancedPerformanceReportingTitle =>
      'Докладване на производителността';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Share crash and performance data to help fix bugs in this app. This is off by default.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Изпращане на отчети за сривове и производителност';

  @override
  String get advancedCrashReportingDescription =>
      'Reports go to the error tracker this build was set up with, even when you\'re signed in to another instance. They\'re linked to a random ID for this install and don\'t include your account ID, instance names or message content.';

  @override
  String get observabilityReportingConsentTitle =>
      'Помогни да оправим сривовете';

  @override
  String get observabilityReportingConsentSubtitle =>
      'The app closed unexpectedly. Sending a crash report helps us find and fix the problem faster.';

  @override
  String get observabilityReportingConsentBody =>
      'Reports include crash logs, errors, performance data, network request timings and the screens and taps that led up to a problem, linked to a random ID for this install. They never include message content, and they go only to the error tracker this build was set up with. You can turn this off at any time.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'За да го включиш по-късно, отвори Настройки → Разширени → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree =>
      'Изпращане на отчети за сривове';

  @override
  String get observabilityReportingConsentDecline => 'Не питай отново';

  @override
  String get observabilityReportingConsentNotNow => 'Не сега';

  @override
  String get advancedSettingsConfigure => 'Конфигуриране';

  @override
  String get advancedSettingsCategoryPrivacy => 'Поверителност';

  @override
  String get advancedSettingsCategoryAppearance => 'Външен вид';

  @override
  String get advancedSettingsCategoryAccessibility => 'Достъпност';

  @override
  String get advancedSettingsCategoryChat => 'Чат';

  @override
  String get advancedSettingsCategoryMedia => 'Медия';

  @override
  String get advancedSettingsCategoryVoice => 'Глас';

  @override
  String get advancedSettingsCategoryDeveloper => 'Разработчик';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Разрешаване на избиране на текст';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Позволява избиране на текст в приложението';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Активиране на миниатюри при превъртане на видео';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Миниатюра или кадър на живо при превъртане на видео';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Хаптична обратна връзка';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Вибрационна обратна връзка при докосване и действия. Няма да се синхронизира между устройствата.';

  @override
  String get advancedSettingShowNekoLabel => 'Показване на Неко';

  @override
  String get advancedSettingShowNekoDescription =>
      'Котето Неко, което гони курсора ти';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Покажи Неко в полето за въвеждане на чат';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Анимация при мащабиране при стартиране';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Намали мащаба на логото при излизане от началния екран';

  @override
  String get advancedSettingSplashQuotesLabel => 'Цитати на началния екран';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Показва случаен цитат на началния екран. Не се синхронизира между устройствата.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Подсказки за клавиатурата';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Показване на клавишните комбинации в подсказките';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Включване на любими';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Показвай любимите навсякъде в приложението';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Поведение при присъединяване към гласов канал';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Потвърждение или двойно щракване при присъединяване към гласов канал в общност';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Изискване на двойно щракване за присъединяване към гласови канали';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Потвърждаване преди присъединяване към гласови канали';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Автоматично изпращане на GIF файлове при избиране';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Автоматично изпращане на GIF файлове от селектора без потвърждение';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'Запазване на любими GIF файлове като запазени медии';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Избери как да се съхраняват любимите GIF файлове';

  @override
  String get advancedSettingMediaButtonsLabel => 'Медийни бутони';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Персонализиране на бутоните и индикаторите върху прикачените файлове и вградените елементи';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Качване на прикачените файлове преди изпращане';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Качването на прикачените файлове започва веднага след добавянето им в полето за съобщение';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Премахване на параметри за проследяване от URL адреси';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Автоматично премахване на параметри за проследяване от URL адресите в съобщенията, които изпращаш';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Доверяване на всички външни линкове';

  @override
  String get advancedSettingSearchEnginesLabel => 'Търсачки';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Конфигуриране на търсачките, които се използват за избрания текст';

  @override
  String get advancedSettingTranslatorsLabel => 'Преводачи';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Конфигуриране на услугите за превод, използвани за избрания текст';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Търсене по изображение';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Доставчици за търсене по изображение';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Лента с действия за съобщения';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Персонализиране на лентата с действия, която се показва при задържане на курсора върху съобщения';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Автоматично довършване на изрази';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Избери какво се показва, когато напишеш двоеточие в полето за съобщение';

  @override
  String get advancedSettingInputButtonsLabel =>
      'Бутони за въвеждане на съобщения';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Избери кои бутони да се показват в полето за съобщения';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Превъртане до долу при изпращане на съобщение';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Избери какво да се случва с чата, след като изпратиш съобщение';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Пропускане на потвърждението за „Маркирай всички като прочетени“';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Маркира веднага всички непрочетени канали във входящите като прочетени, без да пита за потвърждение';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Скрий заглушените канали по подразбиране';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Скриване на заглушени канали от страничните ленти на общностите';

  @override
  String get advancedSettingShowGifIndicatorLabel =>
      'Показване на индикатор за GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Показване на индикатор за изтичане на прикачен файл';

  @override
  String get advancedSettingShowMediaDeleteLabel =>
      'Показване на бутон за изтриване';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Показване на бутон за изтегляне';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Показване на бутон „Любими“';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Показване на бутон за потискане на вградени елементи';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Показване на лентата с действия за съобщения';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Показване само на бутона \"Още\"';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Показване на бързи реакции';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Разгъване при натискане на Shift';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Показване на стандартни емоджита в автоматичното довършване на изрази';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Показване на персонализирани емоджита в автоматичното довършване на изрази';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Показване на стикери в автоматичното довършване на изрази';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Показване на запазена медия в автоматичното довършване на изрази';

  @override
  String get advancedSettingShowGifsButtonLabel =>
      'Показване на бутона за GIF файлове';

  @override
  String get advancedSettingShowMediaButtonLabel =>
      'Показване на бутона за медия';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Показване на бутона за стикери';

  @override
  String get advancedSettingShowEmojiButtonLabel =>
      'Показване на бутона за емоджита';

  @override
  String get advancedSettingShowSendButtonLabel =>
      'Показване на бутона за изпращане';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Показване на известия за нови устройства';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Показване на подкана при нови аудиоустройства';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Управление на силата на звука по връзки';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Показване на плъзгачи за силата на звука на участниците за всяко устройство в гласовите менюта';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Поведение при предварителен преглед на споделянето на екрана';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Преглед, изскачащ прозорец и поведение на миниатюрите на стрийма';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Кодек за споделяне на екран';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Видеокодек за споделяне на екрана';

  @override
  String get advancedSettingScreenShareCodecAuto =>
      'Автоматично (препоръчително)';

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
      'Пауза на прегледа на споделения от мен екран във фонов режим';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Скрий миниатюрата за предварителен преглед на моя поток';

  @override
  String get advancedSettingDeveloperModeLabel =>
      'Включване на режим за разработчици';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Включване на режим за разработчици';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Търсачка по подразбиране';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Избери коя търсачка да се използва по подразбиране при търсене на избран текст.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => 'Вградени търсачки';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Активирай или деактивирай вградените търсачки. Активираните търсачки се показват в контекстното меню на съобщението, когато е избран текст.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Персонализирани търсачки';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Добавете собствени търсачки с персонализиран URL шаблон. Използвайте „$query“ като заместител на текста за търсене.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Добавяне на търсачка';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Активирай поне една търсачка по-долу.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Премахване на търсачка';

  @override
  String get advancedSettingDefaultTranslatorLabel =>
      'Преводач по подразбиране';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Избери кой преводач да се използва по подразбиране при превод на избран текст.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Вградени преводачи';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Активирай или деактивирай вградените преводачи. Активираните преводачи се показват в контекстното меню на съобщението, когато е избран текст.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Персонализирани преводачи';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Добавете свои собствени преводачи с персонализиран URL шаблон. Използвайте \'$query\' като заместител на текста за превод.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Добавяне на преводач';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Активирай поне един преводач по-долу.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Премахване на преводача';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Търсене по изображение по подразбиране';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Избери коя услуга за обратно търсене на изображения да се използва по подразбиране, когато търсиш изображение.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Вградено търсене по изображение';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Включи или изключи вградените услуги за търсене по изображение. Включените услуги се показват в опциите на изображенията.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Персонализирано търсене по изображение';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Добавете свои собствени доставчици за търсене по изображение с персонализиран шаблон за URL адрес. Използвайте \'$url\' като заместител на URL адреса на изображението.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Добавяне на търсене по изображение';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Търсене с $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Превод с $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Активирай поне един доставчик на обратно търсене на изображения по-долу.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Премахване на обратно търсене на изображения';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Добавяне на търсачка';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Редактиране на търсачка';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Добавяне на доставчик на преводи';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Редактиране на доставчик на преводи';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Добавяне на търсачка по изображение';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Редактиране на търсачка по изображение';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Име';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL шаблон';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Моята търсачка';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Моят преводач';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Моето търсене по изображение';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Използвайте \'$query\', където трябва да се постави текстът за търсене.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Използвайте „$query“, където трябва да се постави текстът за превод.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Използвайте \'$url\', където трябва да се постави URL адресът на изображението.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Името е задължително.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Изисква се URL шаблон.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL шаблонът трябва да съдържа плейсхолдъра „$query“.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL шаблонът трябва да съдържа плейсхолдър \"$url\".';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URL шаблонът трябва да е валиден URL адрес.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Добавяне';

  @override
  String get advancedSettingEditSearchProviderAction => 'Редактиране';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Премахване';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Сигурни ли сте, че искате да премахнете $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Приложения';

  @override
  String get userSettingsNavAppLogs => 'Дневници на приложението';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Политика за поверителност на приложението Fluxer';

  @override
  String get userSettingsTitle => 'Настройки';

  @override
  String get userSettingsCopyAppInfo =>
      'Копиране на информацията за приложението';

  @override
  String get userSettingsNavDeveloperTools => 'Инструменти за разработчици';

  @override
  String get userSettingsNavLimitsConfig => 'Конфигурация на лимити';

  @override
  String get userSettingsNavFeatureFlags => 'Знамена на функции';

  @override
  String get userSettingsNavHelp => 'Помощ и поддръжка';

  @override
  String get userSettingsNavWhatsNew => 'Какво ново';

  @override
  String get userSettingsJoinFluxerLabs => 'Присъединете се към Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Изпрати отзив';

  @override
  String get userSettingsNavAppLicenses => 'Лицензи на приложения';

  @override
  String get userSettingsAppLicensesDescription =>
      'Софтуер с отворен код, използван от това приложение. Това приложение е изградено с Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Не успяхме да заредим лицензите за приложенията.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лиценза',
      one: '$count лиценз',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Изход';

  @override
  String get userSettingsLogOutConfirmTitle => 'Да излезеш ли?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Можеш да влезеш отново по всяко време.';

  @override
  String get quickSwitcherTabSearch => 'Търсене';

  @override
  String get quickSwitcherTabFriends => 'Приятели';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Търсене на канали, хора или общности';

  @override
  String get quickSwitcherSearchFriends => 'Търсене на приятели';

  @override
  String get quickSwitcherNoMatchesFound => 'Няма намерени съвпадения';

  @override
  String get quickSwitcherEmptyHint =>
      'Опитай с друго име или използвай префиксите @ / # / ! / *, за да филтрираш резултатите.';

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
  String get quickSwitcherSectionPeople => 'Хора';

  @override
  String get quickSwitcherSectionGroupMessages => 'Съобщения от групи';

  @override
  String get quickSwitcherSectionTextChannels => 'Текстови канали';

  @override
  String get quickSwitcherSectionThreads => 'Нишки';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Гласови канали';

  @override
  String get quickSwitcherSectionCommunities => 'Общности';

  @override
  String get quickSwitcherSectionSettings => 'Настройки';

  @override
  String get quickSwitcherHomeLabel => 'Начало';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Директни съобщения';

  @override
  String get quickSwitcherFavoritesLabel => 'Любими';

  @override
  String get quickSwitcherUserSettingsLabel => 'Потребителски настройки';

  @override
  String get quickSwitcherNotificationsLabel => 'Известия';

  @override
  String get quickSwitcherBookmarksLabel => 'Отметки';

  @override
  String get savedMessagesEmptyTitle => 'Няма отметки';

  @override
  String get savedMessagesEmptyBody =>
      'Добавяй съобщения в отметки, за да ги запазиш за по-късно.';

  @override
  String get savedMessagesEndBody => 'Няма какво друго да видите тук.';

  @override
  String get savedMessagesRemoveTooltip => 'Премахване на отметката';

  @override
  String get savedMessagesAddedToast => 'Добавено към отметки';

  @override
  String get savedMessagesRemovedToast => 'Премахнато от отметки';

  @override
  String get quickSwitcherMentionsLabel => 'Споменавания';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Все още нямаш приятели';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Добави приятел, за да започнеш.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Няма приятели, които да отговарят на търсенето';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Опитай с друго име.';

  @override
  String get quickSwitcherSearchAliasUser => 'Потребител';

  @override
  String get quickSwitcherSearchAliasYou => 'Ти';

  @override
  String get quickSwitcherSearchAliasDm => 'ЛС';

  @override
  String get quickSwitcherSearchAliasDms => 'Лични съобщения';

  @override
  String get quickSwitcherSearchAliasMessages => 'Съобщения';

  @override
  String get quickSwitcherSearchAliasFav => 'Любими';

  @override
  String get quickSwitcherSearchAliasStarred => 'С любими';

  @override
  String get quickSwitcherSearchAliasInbox => 'Входящи';

  @override
  String get quickSwitcherSearchAliasSaved => 'Запазено';

  @override
  String get uiClose => 'Затвори';

  @override
  String get chatJumpToBottom => 'Премини към дъното';

  @override
  String get chatUnreadDividerNew => 'Нови';

  @override
  String get uiConfirm => 'Потвърди';

  @override
  String get uiUnderstood => 'Разбрано';

  @override
  String get uiLoading => 'Зареждане';

  @override
  String get uiSearch => 'Търсене';

  @override
  String get uiStartCall => 'Започване на разговор';

  @override
  String get uiStartVideoCall => 'Започване на видеоразговор';

  @override
  String get uiPlay => 'Пусни';

  @override
  String get uiPause => 'Пауза';

  @override
  String get uiDownload => 'Изтегляне';

  @override
  String get uiMoreActions => 'Още действия';

  @override
  String get uiUnsavedChanges => 'Незапазени промени';

  @override
  String get uiReset => 'Нулиране';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Отваряне на палитрата с цветове';

  @override
  String get uiSelectPlaceholder => 'Избери';

  @override
  String get uiSearchPlaceholder => 'Търсене';

  @override
  String get uiNoOptionsFound => 'Не са намерени опции';

  @override
  String get uiDismissNotification => 'Затвори известие';

  @override
  String get uiColorPickerTitle => 'Избор на цвят';

  @override
  String get mentionConfirmTitle => 'Споменаване на всички?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Това ще извести $count членове. Да продължим?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Това ще уведоми $count онлайн членове. Продължаване?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Това ще извести $count членове с ролята $roleName. Да продължим?';
  }

  @override
  String get mentionConfirmButton => 'Споменаване';

  @override
  String get composerEmojiUnavailable =>
      'Не можеш да използваш този емотикон тук.';

  @override
  String get instanceUrlLabel => 'URL на инстанцията';

  @override
  String get instanceUrlPlaceholder => 'chat.example.org';

  @override
  String get instanceUrlHelper =>
      'Enter the exact address of the instance you want to use, such as chat.example.org or 203.0.113.5:8443.';

  @override
  String get resetToDefaultInstance => 'Reset to default instance';

  @override
  String get instanceConnect => 'Свързване';

  @override
  String get instanceConnecting => 'Свързване…';

  @override
  String get instanceConnectFailed => 'Неуспешно свързване към инстанция';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Не успяхме да се свържем с $domain. Опитай отново.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Не успяхме да прочетем конфигурацията на тази инстанция. Провери адреса и опитай отново.';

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
      'Тази инстанция не може да се използва';

  @override
  String get instanceCompatibilityRetry => 'Опитай отново';

  @override
  String get instanceCompatibilityUpdateApp => 'Актуализиране на приложението';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Провери страницата за състоянието за новини.';

  @override
  String get instanceCompatibilityStatusPageLink => 'страница за състоянието';

  @override
  String get recentInstances => 'Последни инстанции';

  @override
  String removeRecentInstance(String domain) {
    return 'Премахни $domain от последните инстанции';
  }

  @override
  String get instanceSheetTitle => 'Свързване към инстанция';

  @override
  String get changeInstance => 'Промяна';

  @override
  String get instanceConnectionRequired =>
      'Свържете се с инстанцията, за да влезете';

  @override
  String get guildNavbarDirectMessages => 'Директни съобщения';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Разгледай общности';

  @override
  String get discoveryExplore => 'Разглеждане';

  @override
  String get discoveryExplorePublicCommunities =>
      'Разгледайте публични общности';

  @override
  String get discoveryListingSubheading =>
      'Искате да включите вашата общност тук? Кандидатствайте, ако отговаряте на изискванията в настройките на вашата общност > Разглеждане.';

  @override
  String get discoverySearchCommunities => 'Търсене на общности';

  @override
  String get discoveryFilterByLanguage => 'Филтриране по език';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Всички езици';

  @override
  String get discoveryAllCategories => 'Всички';

  @override
  String get discoveryCategoryGaming => 'Игри';

  @override
  String get discoveryCategoryMusic => 'Музика';

  @override
  String get discoveryCategoryEntertainment => 'Развлечения';

  @override
  String get discoveryCategoryEducation => 'Образование';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Наука и технологии';

  @override
  String get discoveryCategoryContentCreator => 'Създател на съдържание';

  @override
  String get discoveryCategoryAnimeAndManga => 'Аниме и манга';

  @override
  String get discoveryCategoryMoviesAndTv => 'Филми и телевизия';

  @override
  String get discoveryCategoryOther => 'Друго';

  @override
  String get discoveryNoCommunitiesMatch => 'Няма съвпадащи общности.';

  @override
  String get discoveryJoinCommunity => 'Присъединяване към общността';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Присъединих се';

  @override
  String discoveryOnlineCount(String count) {
    return '$count онлайн';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString членове',
      one: '$countString член',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Няма описание.';

  @override
  String get discoveryCommunities => 'Общности';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Неуспешно присъединяване към общността';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Нещо се обърка. Опитай отново след малко.';

  @override
  String get discoveryJoinErrorFullTitle => 'Тази общност е пълна';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Тази общност е достигнала лимита си за членове, така че не можеш да се присъединиш в момента.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'Достигна лимита за общности';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Достигна максималния брой общности. Напусни една и опитай отново.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Не можеш да се присъединиш към тази общност';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Наложена ти е забрана в тази общност.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Тази общност вече не е налична';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Може да е напуснала „Разглеждане“ или да е изключила новите присъединявания. Презареди страницата и няма да я виждаш повече.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Действаш твърде бързо';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Изчакай малко и опитай отново.';

  @override
  String get guildNavbarAddCommunity => 'Добавяне на общност';

  @override
  String get guildNavbarHelp => 'Помощ';

  @override
  String get scrollIndicatorNew => 'Ново';

  @override
  String get scrollIndicatorNewMessages => 'Нови съобщения';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Свиване на $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'избрано';

  @override
  String get guildNavbarGuildUnread => 'непрочетени';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count споменавания',
      one: '$count споменаване',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'заглушено';

  @override
  String get authShowPassword => 'Покажи паролата';

  @override
  String get authHidePassword => 'Скрий паролата';

  @override
  String get authCheckStillWorking => 'Все още работим по въпроса…';

  @override
  String get authVerificationFailed =>
      'Неуспешно завършване на проверката. Опитайте отново.';

  @override
  String get chatLoadingMessages => 'Зареждане на съобщения';

  @override
  String get friendsMessageFriend => 'Изпрати съобщение';

  @override
  String get friendsFriendActions => 'Действия с приятел';

  @override
  String get friendsAcceptRequest => 'Приемане на покана за приятелство';

  @override
  String get friendsDeclineRequest => 'Отхвърли заявката за приятелство';

  @override
  String get friendsCancelRequest => 'Отмяна на поканата за приятелство';

  @override
  String get friendsOpenInbox => 'Входящи';

  @override
  String get friendsPageTitle => 'Моите приятели';

  @override
  String get friendsActiveNowTitle => 'Активни сега';

  @override
  String get friendsActiveNowEmptyTitle => 'Засега е тихо...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Когато приятелите са активни в гласовите канали, тяхната активност ще се показва тук.';

  @override
  String get friendsTabOnline => 'Онлайн';

  @override
  String get friendsTabAll => 'Всички';

  @override
  String get friendsTabPending => 'В изчакване';

  @override
  String get friendsTabBlocked => 'Блокирани';

  @override
  String get friendsSearchOnline => 'Търсене на приятели онлайн';

  @override
  String get friendsSearchAll => 'Търсене на приятели';

  @override
  String get friendsSearchPending => 'Търсене на чакащи покани';

  @override
  String get friendsSearchBlocked => 'Търсене на блокирани потребители';

  @override
  String get friendsEmptySearchTitle =>
      'Няма приятели, които да отговарят на търсенето';

  @override
  String get friendsEmptySearchBody =>
      'Опитай с друго име или провери правописа.';

  @override
  String get friendsEmptyOnlineTitle => 'Няма приятели онлайн';

  @override
  String get friendsEmptyOnlineBody =>
      'Когато влязат онлайн, ще се появят тук.';

  @override
  String get friendsEmptyAllTitle => 'Все още нямаш приятели';

  @override
  String get friendsEmptyAllBody =>
      'Там, накъдето отиваме, ни трябват още приятели.';

  @override
  String get friendsEmptyPendingTitle => 'Няма чакащи покани';

  @override
  String get friendsEmptyPendingBody =>
      'Чакащите покани за приятелство се показват тук.';

  @override
  String get friendsEmptyBlockedBody => 'Не си блокирал никого.';

  @override
  String get friendsOutgoingStatus => 'Изходяща покана за приятелство';

  @override
  String get friendsBlockedStatus => 'Блокиран';

  @override
  String get profileRemoveFriend => 'Премахване от приятели';

  @override
  String get profileUnblockUser => 'Отблокиране на потребител';

  @override
  String get profileAcceptFriendRequest => 'Приемане на покана за приятелство';

  @override
  String get profileCancelFriendRequest => 'Отмяна на поканата за приятелство';

  @override
  String get profileSendFriendRequest => 'Добавяне на приятел';

  @override
  String get accountOverflowMenu => 'Опции на профила';

  @override
  String get navHome => 'Начало';

  @override
  String get navNotifications => 'Известия';

  @override
  String get navYou => 'Ти';

  @override
  String get guildFolderSettingsTitle => 'Настройки на папката';

  @override
  String get guildFolderNameLabel => 'Име на папката';

  @override
  String get guildFolderColorLabel => 'Цвят на папката';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Показване на икона при свиване';

  @override
  String get guildFolderIconLabel => 'Икона на папка';

  @override
  String get guildFolderDelete => 'Изтриване на папка';

  @override
  String get guildFolderIconFolder => 'Папка';

  @override
  String get guildFolderIconStar => 'Звезда';

  @override
  String get guildFolderIconHeart => 'Сърце';

  @override
  String get guildFolderIconBookmark => 'Отметка';

  @override
  String get guildFolderIconGameController => 'Геймпад';

  @override
  String get guildFolderIconShield => 'Щит';

  @override
  String get guildFolderIconMusicNote => 'Музикална нота';

  @override
  String get guildFolderMarkAsRead => 'Маркирай папката като прочетена';

  @override
  String get guildBulkMuteCommunities =>
      'Изключване на известията за общностите';

  @override
  String get guildBulkUnmuteCommunities =>
      'Включване на известията за общностите';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Настройки за известия на общността';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Настройки за поверителност на общността';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Разреши @everyone и @here';

  @override
  String get guildBulkAllowRoleMentions =>
      'Разрешаване на споменавания на роли';

  @override
  String get guildBulkEnableMobilePush => 'Включване на мобилни известия';

  @override
  String get guildBulkDisableMobilePush =>
      'Изключване на мобилните push известия';

  @override
  String get guildBulkAllowDirectMessages =>
      'Разрешаване на директни съобщения';

  @override
  String get guildBulkBlockDirectMessages => 'Блокиране на директни съобщения';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Разрешаване на директни съобщения от ботове';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Блокиране на директни съобщения от ботове';

  @override
  String get guildNavbarGroupDm => 'Групово DM';

  @override
  String get guildNavbarCreateChannel => 'Създаване на канал';

  @override
  String get guildNavbarChannelType => 'Тип на канала';

  @override
  String get guildNavbarTextChannel => 'Текстов канал';

  @override
  String get guildNavbarTextChannelDescription =>
      'Изпращайте съобщения, изображения, GIF файлове и емотикони';

  @override
  String get guildNavbarVoiceChannel => 'Гласов канал';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Прекарвайте време заедно с глас, видео и споделяне на екран';

  @override
  String get guildNavbarLinkChannel => 'Свързване на канал';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Бърз достъп до външен уебсайт или ресурс';

  @override
  String get guildNavbarNameLabel => 'Име';

  @override
  String get guildNavbarNewChannelHint => 'нов-канал';

  @override
  String get guildNavbarUrlLabel => 'URL адрес';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Избор на тип канал';

  @override
  String get guildNavbarPrivateChannel => 'Частен канал';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Само избрани членове и роли ще могат да виждат този канал.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Добавяне на членове или роли';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Търсене на членове или роли';

  @override
  String get guildNavbarCreateCategory => 'Създаване на категория';

  @override
  String get guildNavbarNewCategoryHint => 'Нова категория';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Покани приятели в $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Получателите ще бъдат пренасочени към #$channelName';
  }

  @override
  String get guildNavbarSearchFriends => 'Търсене на приятели';

  @override
  String get guildNavbarNoFriendsYet => 'Все още нямаш приятели';

  @override
  String get guildNavbarNoResults => 'Няма резултати';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Или изпратете покана по линк на приятел:';

  @override
  String get guildNavbarInviteLink => 'Линк за покана';

  @override
  String get guildNavbarCopy => 'Копирай';

  @override
  String get guildNavbarCopied => 'Копирано!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Вашата покана изтича след 7 дни.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Този линк за покана никога не изтича.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Вашата покана изтича след $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Редактиране на линк за покана';

  @override
  String get guildNavbarInviteLinkSettings => 'Настройки на линка за покана';

  @override
  String get guildNavbarExpireAfter => 'Изтича след';

  @override
  String get guildNavbarMaxUses => 'Макс. брой използвания';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Предоставяне на временен достъп';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Членовете ще бъдат премахвани, когато излязат офлайн, освен ако не им бъде присвоена роля';

  @override
  String get guildNavbarCreateNewLink => 'Създаване на нов линк';

  @override
  String get guildNavbarSent => 'Изпратено';

  @override
  String get guildNavbarInvite => 'Покани';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Напускане на общността';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Сигурни ли сте, че искате да напуснете тази общност? Вече няма да можете да виждате съобщения.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Напускане на общността';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Да изтриеш ли съобщенията си в тази общност?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Изтрийте завинаги всички съобщения, които сте изпратили тук, във всеки канал. Не може да бъде отменено.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm =>
      'Изтриване на съобщенията ми';

  @override
  String get guildNavbarDeletedYourMessages => 'Изтрихте съобщенията си';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Съобщенията ти не можаха да бъдат изтрити';

  @override
  String get guildNavbarRemoveOverride => 'Премахване на изключението';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Заглушен до $formattedDate';
  }

  @override
  String get channelMutedHint => 'Заглушено';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Достъпно само за служители на $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Поканите са временно на пауза в тази общност';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Поканите са на пауза след предполагаема атака';

  @override
  String get guildNavbarDurationNever => 'никога';

  @override
  String get guildNavbarDuration30Minutes => '30 минути';

  @override
  String get guildNavbarDuration1Hour => '1 час';

  @override
  String get guildNavbarDuration6Hours => '6 часа';

  @override
  String get guildNavbarDuration12Hours => '12 часа';

  @override
  String get guildNavbarDuration1Day => '1 ден';

  @override
  String get guildNavbarDuration7Days => '7 дни';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count секунди';
  }

  @override
  String get guildNavbarNever => 'Никога';

  @override
  String get guildNavbarNoLimit => 'Без ограничение';

  @override
  String get guildNavbarOneUse => '1 използване';

  @override
  String guildNavbarUses(int count) {
    return '$count пъти';
  }

  @override
  String get guildMenuMarkAsRead => 'Маркирай като прочетено';

  @override
  String get guildMenuInviteMembers => 'Покани членове';

  @override
  String get guildMenuCommunitySettings => 'Настройки на общността';

  @override
  String get guildMenuEditCommunityProfile =>
      'Редактиране на профила в общността';

  @override
  String get guildMenuUnmuteCommunity => 'Включване на известията за общността';

  @override
  String get guildMenuMuteCommunity => 'Изключване на известията за общността';

  @override
  String get guildMenuHideMutedChannels => 'Скрий заглушените канали';

  @override
  String get guildMenuDebugCommunity => 'Отстраняване на грешки в общността';

  @override
  String get guildMenuCopyCommunityId => 'Копирай ID на общността';

  @override
  String get guildMenuReportCommunity => 'Докладване на общност';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'До $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Общи';

  @override
  String get guildMenuSettingsRoles => 'Роли и разрешения';

  @override
  String get guildMenuSettingsEmoji => 'Емотикони';

  @override
  String get guildMenuSettingsStickers => 'Стикери';

  @override
  String get guildMenuSettingsSafetyModeration => 'Безопасност и модерация';

  @override
  String get guildMenuSettingsActivityLog => 'Дневник на активността';

  @override
  String get guildMenuSettingsWebhooks => 'Уебхукове';

  @override
  String get guildMenuSettingsDiscovery => 'Разглеждане';

  @override
  String get guildMenuSettingsMembers => 'Членове';

  @override
  String get guildMenuSettingsInviteLinks => 'Покани';

  @override
  String get guildMenuSettingsBans => 'Забрани';

  @override
  String get guildMenuSettingsChannels => 'Канали';

  @override
  String get guildSettingsNoPermission =>
      'Нямате разрешение да видите този раздел от настройките.';

  @override
  String get guildSettingsOverviewIconTitle => 'Икона';

  @override
  String get guildSettingsOverviewBannerTitle => 'Банер';

  @override
  String get guildSettingsOverviewNameTitle => 'Име';

  @override
  String get guildSettingsOverviewNameHint => 'Моята страхотна общност';

  @override
  String get guildSettingsCreateRole => 'Създаване на роля';

  @override
  String get guildSettingsRolesListTitle => 'Роли';

  @override
  String get guildSettingsRolesNewRole => 'Нова роля';

  @override
  String get guildSettingsRolesDeleteRole => 'Изтриване на роля';

  @override
  String get guildSettingsRolesBackToRoles => 'Назад към ролите';

  @override
  String get guildSettingsBackToSettings => 'Назад към настройките';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Редактиране на „$name“';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Настройване на ролята и нейните разрешения';

  @override
  String get guildSettingsRolesDisplaySection => 'Показване';

  @override
  String get guildSettingsRolesRoleName => 'Име на ролята';

  @override
  String get guildSettingsRolesRoleColor => 'Цвят на ролята';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Въведи цвят (шестнадесетичен код, rgb(), hsl() или име) или използвай палитрата.';

  @override
  String get guildSettingsRolesShowSeparately => 'Показвай тази роля отделно';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Показва членовете с тази роля в отделна секция в списъка с членове.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Разрешаване на споменавания за тази роля';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Членовете с разрешението „$permission“ винаги могат да споменават роли, независимо от тази настройка.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Икона на ролята';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Качи изображение или избери емоджи. До името на всеки член се показва иконата на най-високата му роля, която има икона.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Поне $minimumSize, до $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Качване на икона на ролята';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Текуща икона на ролята, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Текуща икона на ролята, качено изображение';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Избери емоджи';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Качване на изображение';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Премахване на икона';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Анимираните икони не се поддържат. Използвай статично изображение.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Този тип файл не се поддържа. Поддържаните типове са $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Това изображение не може да се зареди. Опитай с друго.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Така изглеждат съобщенията';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Икона на ролята, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Изрязване на икона на роля';

  @override
  String get roleIconCropSave => 'Запазване на иконата';

  @override
  String get roleIconCropSkip => 'Пропусни изрязването';

  @override
  String get roleIconCropFailed =>
      'Неуспешно изрязване на иконата. Опитай отново.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Плъзни, за да преместиш иконата на ролята, и използвай колелцето на мишката или щипка, за да мащабираш. Препоръчителният минимален размер е $minimumWidth×$minimumHeight пиксела.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Използвай този бутон, за да изчистиш бързо всички разрешения.';

  @override
  String get guildSettingsRolesClearPermissions => 'Изчистване на разрешенията';

  @override
  String get guildSettingsRolesPermissionsSection => 'Разрешения';

  @override
  String get guildSettingsRolesSearchPermissions => 'Търсене на разрешения';

  @override
  String get guildSettingsRolesDenseLayout => 'Сбит изглед';

  @override
  String get guildSettingsRolesComfyLayout => 'Удобно оформление';

  @override
  String get guildSettingsRolesSingleColumn => 'Една колона';

  @override
  String get guildSettingsRolesTwoColumns => 'Две колони';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Няма намерени разрешения';

  @override
  String get guildSettingsRolesHoistOrder => 'Подредба на показване';

  @override
  String get guildSettingsRolesResetHoistOrder =>
      'Възстановяване по подразбиране';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Плъзни ролите, за да промениш реда им в списъка с членове.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Няма роли, показвани отделно. Включи „Показвай тази роля отделно“ за дадена роля, за да я видиш тук.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Нужно е да имате разрешението „$permission“, за да редактирате тези разрешения';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Не можеш да редактираш роля, която е на твоето или по-високо ниво';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Не можеш да дадеш разрешение, което нямаш';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Не можеш да премахнеш това разрешение, защото така ще го премахнеш и от себе си';

  @override
  String get guildSettingsRolesUpdatedSuccess =>
      'Ролите са актуализирани успешно';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Ролята е създадена успешно';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Ролята е изтрита успешно';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Редът на показване е върнат към стойността по подразбиране';

  @override
  String get guildSettingsRolesNameRequiredTitle =>
      'Името на ролята е задължително';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Дай име на ролята, преди да запазиш.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Ролята не можа да бъде създадена';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Неуспешно актуализиране на ролите';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Ролята не можа да бъде изтрита';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '„$name“ не може да бъде изтрит. Опитайте отново.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Неуспешно нулиране на реда на показване';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Опитай отново след малко.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Сигурни ли сте, че искате да изтриете ролята $name? Всички членове с тази роля вече няма да я имат.';
  }

  @override
  String get permissionCategoryCommunityWide => 'За цялата общност';

  @override
  String get permissionCategoryMessagesMedia => 'Съобщения и медия';

  @override
  String get permissionCategoryModeration => 'Модерация';

  @override
  String get permissionCategoryChannelAccess => 'Достъп до канал';

  @override
  String get permissionCategoryChannelManagement => 'Управление на канали';

  @override
  String get permissionCategoryAudioVideo => 'Аудио и видео';

  @override
  String get permissionAdministrator => 'Администратор';

  @override
  String get permissionAdministratorDescription =>
      'Предоставя всички разрешения и заобикаля ограниченията на канала. Изключително чувствително разрешение.';

  @override
  String get permissionViewActivityLog => 'Преглед на дневника за активност';

  @override
  String get permissionViewActivityLogDescription =>
      'Преглед на дневника за активност на общността с промените и модераторските действия.';

  @override
  String get permissionManageCommunity => 'Управление на общността';

  @override
  String get permissionManageCommunityDescription =>
      'Редактиране на общи настройки като име, описание и икона.';

  @override
  String get permissionManageRoles => 'Управление на роли';

  @override
  String get permissionManageRolesDescription =>
      'Създаване, редактиране или изтриване на роли под най-високата ти роля. Позволява също редактиране на презаписванията на разрешенията за канали.';

  @override
  String get permissionManageChannels => 'Управление на канали';

  @override
  String get permissionManageChannel => 'Управление на канала';

  @override
  String get permissionManageChannelDescription =>
      'Преименуване и редактиране на настройките на този канал.';

  @override
  String get permissionManagePermissions => 'Управление на разрешения';

  @override
  String get permissionManagePermissionsDescription =>
      'Редактиране на презаписванията за роли и членове в този канал.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Създаване, редактиране или изтриване на уебхукове за този канал.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Преглед на списъка с членове за този канал.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Управлявай линковете за покани за този канал.';

  @override
  String get permissionOverwriteDeny => 'Отказване';

  @override
  String get permissionOverwriteInherit => 'Неутрално (наследяване)';

  @override
  String get permissionOverwriteAllow => 'Разрешаване';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Използвай тези бутони, за да зададеш бързо всички разрешения.';

  @override
  String get permissionManageChannelsDescription =>
      'Създаване, редактиране или изтриване на канали и категории.';

  @override
  String get permissionKickMembers => 'Изгонване на членове';

  @override
  String get permissionBanMembers => 'Забраняване на достъп на членове';

  @override
  String get permissionCreateInviteLinks => 'Създаване на линкове за покани';

  @override
  String get permissionChangeOwnNickname => 'Промяна на собствения прякор';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Актуализиране на собствения прякор.';

  @override
  String get permissionManageNicknames => 'Управление на прякори';

  @override
  String get permissionManageNicknamesDescription =>
      'Промяна на прякорите на другите членове.';

  @override
  String get permissionCreateEmojiStickers => 'Създаване на емоджита и стикери';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Качване на нови емоджита и стикери и управление на собствените ти творения.';

  @override
  String get permissionManageEmojiStickers =>
      'Управление на емоджита и стикери';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Редактиране или изтриване на емоджита и стикери, създадени от други членове.';

  @override
  String get permissionManageWebhooks => 'Управление на уебхукове';

  @override
  String get permissionManageWebhooksDescription =>
      'Създаване, редактиране или изтриване на уебхукове.';

  @override
  String get permissionSendMessages => 'Изпращане на съобщения';

  @override
  String get permissionSendTtsMessages => 'Изпращане на TTS съобщения';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Изпращане на съобщения с преобразуване на текст в реч.';

  @override
  String get permissionManageMessages => 'Управление на съобщения';

  @override
  String get permissionManageMessagesDescription =>
      'Изтриване на съобщения от други членове. Закачането се контролира отделно.';

  @override
  String get permissionPinMessages => 'Закачане на съобщения';

  @override
  String get permissionEmbedLinks => 'Вграждане на линкове';

  @override
  String get permissionAttachFiles => 'Прикачване на файлове';

  @override
  String get permissionMentionEveryone => 'Използвайте @everyone/@here и @роля';

  @override
  String get permissionMentionEveryoneDescription =>
      'Споменаване на всички или на която и да е роля (дори ако ролята не е настроена да може да бъде споменавана).';

  @override
  String get permissionUseExternalEmoji => 'Използване на външни емоджита';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Използване на емоджита от други общности.';

  @override
  String get permissionUseExternalStickers => 'Използване на външни стикери';

  @override
  String get permissionAddReactions => 'Добавяне на реакции';

  @override
  String get permissionAddReactionsDescription =>
      'Добавяне на нови реакции към съобщения.';

  @override
  String get permissionBypassSlowmode => 'Заобикаляне на бавен режим';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Игнориране на ограниченията за честота на съобщенията за канал.';

  @override
  String get permissionTimeOutMembers =>
      'Налагане на време за изчакване на членове';

  @override
  String get permissionTimeOutMembersDescription =>
      'Забраняване на членовете да изпращат съобщения, да реагират и да се присъединяват към гласови канали за определен период.';

  @override
  String get permissionViewChannel => 'Преглед на канал';

  @override
  String get permissionViewChannelMembers => 'Преглед на членовете на канала';

  @override
  String get permissionViewChannelMembersDescription =>
      'Преглед на списъка с членове за каналите в тази общност.';

  @override
  String get permissionConnect => 'Свързване';

  @override
  String get permissionSpeak => 'Говорене';

  @override
  String get permissionStreamVideo => 'Предаване на видео';

  @override
  String get permissionUseVoiceActivity => 'Използване на гласова активност';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Без това разрешение се изисква „Натисни и говори“.';

  @override
  String get permissionPrioritySpeaker => 'Приоритетен говорител';

  @override
  String get permissionMuteMembers => 'Изключване на микрофона на членове';

  @override
  String get permissionDeafenMembers => 'Изключване на звука на членове';

  @override
  String get permissionMoveMembers => 'Преместване на членове';

  @override
  String get permissionMoveMembersDescription =>
      'Плъзнете членове между канали, до които имат достъп.';

  @override
  String get permissionSetVoiceRegion => 'Задаване на гласов регион';

  @override
  String get permissionManageThreads => 'Управление на нишки';

  @override
  String get permissionManageThreadsDescription =>
      'Преименуване, архивиране, заключване и изтриване на нишки, задаване на бавен режим за тях и преглед на частни нишки.';

  @override
  String get permissionCreatePublicThreads => 'Създаване на публични нишки';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Започване на нишки, които се виждат от всички, които имат достъп до канала.';

  @override
  String get permissionCreatePrivateThreads => 'Създаване на частни нишки';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Започване на нишки само с покана.';

  @override
  String get permissionSendMessagesInThreads =>
      'Изпращане на съобщения в нишки';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Изпращане на съобщения в нишки и публикации във форуми.';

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
  String get threadErrorArchived => 'Тази нишка е архивирана.';

  @override
  String get threadErrorLocked =>
      'Тази нишка е заключена. Само модераторите могат да пишат в нея или да я отворят отново.';

  @override
  String get threadErrorAlreadyCreated => 'За това съобщение вече има нишка.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Тази общност достигна ограничението си за активни нишки.';

  @override
  String get threadErrorMaxMembers =>
      'Тази нишка достигна ограничението си за членове.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'В този форум може да бъде закачена само една публикация.';

  @override
  String get threadErrorMaxForumTags =>
      'Един форум може да има най-много 20 етикета.';

  @override
  String get threadErrorTagNamesUnique =>
      'Имената на етикетите трябва да са уникални.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Добави етикет, който всички могат да използват, преди да направиш етикетите задължителни.';

  @override
  String get threadErrorTagRequired =>
      'Избери поне един етикет за тази публикация.';

  @override
  String get threadErrorUnknownTag =>
      'Един от избраните етикети вече не съществува.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Тези настройки за известия не са валидни за нишка.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Публикациите все още се индексират. Опитай отново след малко.';

  @override
  String get threadErrorInvalidChannelType =>
      'Това действие не е налично в този канал.';

  @override
  String get threadCreate => 'Създаване на нишка';

  @override
  String get threadName => 'Име на нишката';

  @override
  String get threadNameRequired => 'Дай име на нишката.';

  @override
  String get threadNewThreadPlaceholder => 'Нова нишка';

  @override
  String get threadPrivate => 'Частна нишка';

  @override
  String get threadPrivateDescription =>
      'Само поканените от теб хора и модераторите могат да виждат тази нишка.';

  @override
  String get threadStarterMessage => 'Съобщение';

  @override
  String get threadStarterMessagePlaceholder =>
      'Въведи съобщение, за да започнеш разговора!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Можеш да започнеш нова нишка след $seconds секунди.',
      one: 'Можеш да започнеш нова нишка след $seconds секунда.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Нишката не можа да бъде започната: $detail';
  }

  @override
  String get threadBrowserTitle => 'Нишки';

  @override
  String get threadBrowserActive => 'Активни';

  @override
  String get threadBrowserArchived => 'Затворени';

  @override
  String get threadBrowserJoined => 'Присъединени';

  @override
  String get threadBrowserOtherActive => 'Други активни нишки';

  @override
  String get threadBrowserPublic => 'Публични нишки';

  @override
  String get threadBrowserPrivate => 'Частни нишки';

  @override
  String get threadBrowserEmpty =>
      'Няма нишки. Съсредоточи се върху един разговор с нишка – временен текстов канал.';

  @override
  String get threadBrowserArchivedEmpty => 'Няма затворени нишки.';

  @override
  String get threadBrowserLoadMore => 'Зареди още';

  @override
  String get threadBrowserSearch => 'Търсене в нишките';

  @override
  String get threadBrowserSearchEmpty => 'Няма намерени нишки';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Опитай друго име или провери другия раздел.';

  @override
  String get threadBrowserSearchFailed =>
      'Търсенето в нишките не успя. Опитай отново по-късно.';

  @override
  String get threadBrowserSearchIndexing =>
      'Търсенето в тази общност се подготвя. Скоро ще опитаме отново...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count съобщения',
      one: '$count съобщение',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Някои от споменатите роли не бяха добавени в тази нишка.';

  @override
  String get threadMembers => 'Членове на нишката';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count членове',
      one: '$count член',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty =>
      'Все още никой не се е присъединил към тази нишка.';

  @override
  String threadRemoveMember(String name) {
    return 'Премахване на $name от нишката';
  }

  @override
  String get threadJoin => 'Присъединяване към нишката';

  @override
  String get threadLeave => 'Напускане на нишката';

  @override
  String get threadJoinNotice =>
      'Присъедини се към тази нишка, за да я следиш в списъка си с канали и да получаваш известия.';

  @override
  String get threadArchivedNotice =>
      'Тази нишка е затворена. Изпращането на съобщение ще я отвори отново.';

  @override
  String get threadLockedNotice =>
      'Тази нишка е заключена. Само модераторите могат да изпращат съобщения.';

  @override
  String get threadArchive => 'Затваряне на нишката';

  @override
  String get threadUnarchive => 'Повторно отваряне на нишката';

  @override
  String get threadLock => 'Заключване на нишката';

  @override
  String get threadUnlock => 'Отключване на нишката';

  @override
  String get threadDelete => 'Изтриване на нишката';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Сигурни ли сте, че искате да изтриете $threadName? Това не може да бъде отменено.';
  }

  @override
  String get threadDeleted => 'Нишката е изтрита';

  @override
  String get threadMarkAsRead => 'Маркирай като прочетено';

  @override
  String get threadMute => 'Изключване на известията за нишката';

  @override
  String get threadUnmute => 'Включване на известията за нишката';

  @override
  String get threadMuted => 'Известията за нишката са изключени';

  @override
  String get threadUnmuted => 'Известията за нишката са включени';

  @override
  String get threadNotificationSettings => 'Настройки за известия';

  @override
  String get threadNotificationParentDefault => 'Както е зададено за канала';

  @override
  String get threadCopyLink => 'Копирай линка';

  @override
  String get threadCopyId => 'Копирай ID на нишката';

  @override
  String get threadMoreOptions => 'Още опции';

  @override
  String get threadSettings => 'Настройки на нишката';

  @override
  String get threadSettingsSaved => 'Настройките на нишката са запазени';

  @override
  String get threadAutoArchive => 'Скриване след неактивност';

  @override
  String get threadAutoArchiveDescription =>
      'Нишката спира да се показва в списъка с канали след този период без активност.';

  @override
  String get threadDefaultAutoArchive =>
      'Скриване след неактивност по подразбиране';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Новите нишки спират да се показват в списъка с канали след този период без активност.';

  @override
  String get threadDefaultSlowmode => 'Бавен режим за нишки по подразбиране';

  @override
  String get threadAutoArchiveOneHour => '1 час';

  @override
  String get threadAutoArchiveOneDay => '24 часа';

  @override
  String get threadAutoArchiveThreeDays => '3 дни';

  @override
  String get threadAutoArchiveOneWeek => '1 седмица';

  @override
  String get threadInvitable => 'Всеки може да кани';

  @override
  String get threadInvitableDescription =>
      'Членовете на тази частна нишка могат да добавят други хора.';

  @override
  String threadStartedBy(String name) {
    return 'Започната от $name';
  }

  @override
  String get threadStarterDeleted => 'Оригиналното съобщение е изтрито.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username започна нишка: $threadLink. Виж $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'всички нишки';

  @override
  String get systemThreadCreatedThreadFallback => 'нишка';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username започна нишка.';
  }

  @override
  String get guildSettingsEmojiEmpty =>
      'Все още няма персонализирани емотикони.';

  @override
  String get guildSettingsStickersEmpty =>
      'Все още няма персонализирани стикери.';

  @override
  String get guildSettingsModerationVerificationTitle =>
      'Потвърждение на членството';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Избери какво трябва да имат членовете, преди да могат да публикуват или да изпращат DM на членове на общността.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Членовете с роли могат да заобиколят тези проверки. За публични пространства препоръчваме да включиш потвърждението.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Общностите, включени в „Разглеждане“, трябва да изискват поне потвърждение на имейл. Не можеш да избереш „Няма“, докато общността ти е включена в „Разглеждане“.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Съдържание за възрастни и предупреждения за съдържание';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Конфигурирайте етикетирането на неподходящо съдържание и незадължителни предупреждения за съдържание за членовете.';

  @override
  String get guildSettingsModerationMatureToggle => 'Съдържание за възрастни';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Маркирайте тази общност като съдържаща неподходящо съдържание.';

  @override
  String get guildSettingsVerificationNone => 'Няма';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Не се изисква потвърждение.';

  @override
  String get guildSettingsVerificationLow => 'Ниско';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Изисква потвърден имейл адрес.';

  @override
  String get guildSettingsVerificationMedium => 'Средно';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Изисква потвърден имейл адрес и акаунт, създаден преди поне 5 минути.';

  @override
  String get guildSettingsVerificationHigh => 'Високо';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Изисква всичко от средно ниво, плюс членство в общността от поне 10 минути.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Проследяване на действията на модераторите в общността.';

  @override
  String get guildSettingsAuditLogEmpty => 'Все още няма записи';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Тук ще се показват действията за модериране и промените в общността.';

  @override
  String get guildSettingsAuditLogFilterFailed =>
      'Couldn\'t load that filter. Choose it again to retry.';

  @override
  String get guildSettingsAuditLogLoadMoreFailed =>
      'Couldn\'t load older entries.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Всички потребители';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Всички действия';

  @override
  String get guildSettingsAuditLogNoReason => 'Не е посочена причина.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Неизвестен потребител';

  @override
  String get guildSettingsAuditLogReason => 'Причина';

  @override
  String get guildSettingsAuditLogSomeone => 'някой';

  @override
  String get guildSettingsAuditLogSomething => 'нещо';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'неизвестно лице';

  @override
  String get guildSettingsAuditLogNothing => 'нищо';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Неизвестна цел';

  @override
  String get auditLogActionGuildUpdate => 'Общността е актуализирана';

  @override
  String get auditLogActionChannelCreate => 'Каналът е създаден';

  @override
  String get auditLogActionChannelUpdate => 'Каналът е актуализиран';

  @override
  String get auditLogActionChannelDelete => 'Каналът е изтрит';

  @override
  String get auditLogActionThreadCreate => 'Нишката е създадена';

  @override
  String get auditLogActionThreadUpdate => 'Нишката е актуализирана';

  @override
  String get auditLogActionThreadDelete => 'Нишката е изтрита';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Добавено е презаписване на канал';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Актуализирано разрешение за канал';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Премахнато е презаписване на канал';

  @override
  String get auditLogActionMemberKick => 'Членът е изгонен';

  @override
  String get auditLogActionMemberPrune => 'Членовете са премахнати';

  @override
  String get auditLogActionMemberBanAdd => 'На члена е наложена забрана';

  @override
  String get auditLogActionMemberBanRemove => 'Забраната на члена е премахната';

  @override
  String get auditLogActionMemberUpdate => 'Членът е актуализиран';

  @override
  String get auditLogActionMemberRoleUpdate =>
      'Ролите на члена са актуализирани';

  @override
  String get auditLogActionMemberMove => 'Членът е преместен';

  @override
  String get auditLogActionMemberDisconnect =>
      'Членът е изключен от гласов канал';

  @override
  String get auditLogActionBotAdd => 'Ботът е добавен';

  @override
  String get auditLogActionRoleCreate => 'Ролята е създадена';

  @override
  String get auditLogActionRoleUpdate => 'Ролята е актуализирана';

  @override
  String get auditLogActionRoleDelete => 'Ролята е изтрита';

  @override
  String get auditLogActionInviteCreate => 'Поканата е създадена';

  @override
  String get auditLogActionInviteUpdate => 'Поканата е актуализирана';

  @override
  String get auditLogActionInviteDelete => 'Поканата е изтрита';

  @override
  String get auditLogActionWebhookCreate => 'Уебхукът е създаден';

  @override
  String get auditLogActionWebhookUpdate => 'Уебхукът е актуализиран';

  @override
  String get auditLogActionWebhookDelete => 'Уебхукът е изтрит';

  @override
  String get auditLogActionEmojiCreate => 'Емоджито е създадено';

  @override
  String get auditLogActionEmojiUpdate => 'Емоджито е актуализирано';

  @override
  String get auditLogActionEmojiDelete => 'Емоджито е изтрито';

  @override
  String get auditLogActionStickerCreate => 'Стикерът е създаден';

  @override
  String get auditLogActionStickerUpdate => 'Стикерът е актуализиран';

  @override
  String get auditLogActionStickerDelete => 'Стикерът е изтрит';

  @override
  String get auditLogActionMessageDelete => 'Съобщението е изтрито';

  @override
  String get auditLogActionMessageBulkDelete => 'Съобщенията са изтрити';

  @override
  String get auditLogActionMessagePin => 'Съобщението е закачено';

  @override
  String get auditLogActionMessageUnpin => 'Съобщението е откачено';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor актуализира настройките на общността.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor създаде канала $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor актуализира канала $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor изтри канала $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor започна нишката $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor актуализира нишката $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor изтри нишката $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor добави разрешения за канала за $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor добави разрешения за канала за $target в $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor промени разрешенията за канала на $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor промени разрешенията за канала за $target в $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor премахна разрешенията за канала за $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor премахна разрешенията за канала за $target в $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor изгони $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor забрани $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor разблокира $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor актуализира $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor промени ролите на $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor изтри неактивни членове.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor премахна членове, неактивни от $days дни.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor премести $target в друг гласов канал.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor премести $target в $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor прекъсна връзката на $target от гласов канал.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor добави бота $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor създаде ролята $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor промени ролята на $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor изтри ролята $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor създаде поканата $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor създаде поканата $target за $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor актуализира поканата $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor актуализира поканата $target за $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor изтри поканата $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor изтри поканата $target за $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor създаде webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor актуализира уебкука $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor изтри уебкука $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor добави емотикона $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor актуализира емоджито $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor изтри емотикона $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor добави стикера $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor актуализира стикера $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor изтри стикера $target.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor изтри съобщение.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor изтри съобщение в $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor изтри няколко съобщения.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor изтри $count съобщения.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor изтри множество съобщения в $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor изтри $count съобщения в $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor прикачи съобщение.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor прикачи съобщение в $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor премахна щифта от съобщение.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor премахна закачане на съобщение в $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor извърши одит на $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Променихте $field от $oldValue на $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Задайте $field на $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Изчистено $field (беше $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Актуализирано $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Преименувах общността на $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Актуализира иконата на общността.';

  @override
  String get auditLogChangePausedInvites => 'Поканите бяха спрени временно.';

  @override
  String get auditLogChangeResumedInvites => 'Поканите бяха възобновени.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Отделеният банер беше включен.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Отделеният банер беше изключен.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Бяха разрешени гъвкави имена на текстови канали.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Гъвкавите имена на текстови канали вече не са разрешени.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Короната на собственика на общността беше скрита.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Короната на собственика на общността вече не е скрита.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Беше разрешено други да клонират емоджитата на тази общност.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Клонирането на емоджитата на тази общност от други вече не е разрешено.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Беше разрешено други да клонират стикерите на тази общност.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Клонирането на стикерите на тази общност от други вече не е разрешено.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Преименувах канала на $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Изчисти темата.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Промених темата на $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Разрешено е съдържание за възрастни.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Деактивирано съдържание за възрастни.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Задайте прякор на $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Премахнат прякор $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Заглуших члена.';

  @override
  String get auditLogChangeUnmutedMember => 'Членът беше размютен.';

  @override
  String get auditLogChangeDeafenedMember => 'Заглуших члена.';

  @override
  String get auditLogChangeUndeafenedMember =>
      'Премахнах заглушаването на члена.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Добавени $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Премахнати $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Зададе иконата на ролята на $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Смени иконата на ролята от $oldEmoji на $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Премахна иконата на ролята';

  @override
  String get auditLogChangeRoleIconSet =>
      'Зададе персонализирана икона за ролята';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Променена е персонализираната икона на ролята';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Премахна персонализираната икона на ролята';

  @override
  String auditLogOptionChannel(String value) {
    return 'Канал: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Съобщение: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Поканен от $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изтрити $count съобщения.',
      one: 'Изтрито $count съобщение.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Премахнати $count членове.',
      one: 'Премахнат $count член.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Тази покана никога не изтича.';

  @override
  String get auditLogOptionTemporaryMembership => 'Предоставя временен достъп.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Предоставя постоянно членство.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Преглеждай и управлявай всички уебхукове, конфигурирани в общността ти.';

  @override
  String get guildSettingsWebhooksEmpty => 'Няма уебхукове';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Тази общност все още няма уебкуки. Отидете на $channelSettingsPath, за да създадете такава.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'За да преглеждате и редактирате уебкуки за тази общност, се нуждаете от разрешението „$permission“.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Неуспешно зареждане на уебхукове';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Възникна грешка при зареждането на уебхуковете. Опитай отново.';

  @override
  String get guildSettingsWebhooksUpdated => 'Уебхуковете са актуализирани';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Неуспешно актуализиране на уебхукове';

  @override
  String get guildSettingsUnknownChannel => 'Неизвестен канал';

  @override
  String get guildSettingsCopiedUrl => 'URL адресът е копиран в клипборда';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Включи общността си в „Разглеждане“, за да могат другите да я намират и да се присъединяват към нея.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Няма достатъчно членове';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count членове',
      one: '$count член',
    );
    return 'Общността ти трябва да има поне $_temp0, преди да може да бъде включена в „Разглеждане“.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Състояние:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'В изчакване';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Одобрено';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Отхвърлено';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Премахнато';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Причина: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Общността ти е включена в „Разглеждане“. Можеш да актуализираш данните на обявата си по-долу или да я оттеглиш, за да я премахнеш.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Заявлението ти е в процес на преглед. Все още можеш да актуализираш данните за обявата си или да оттеглиш заявлението.';

  @override
  String get guildSettingsDiscoveryCategory => 'Категория';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Избери категорията, която най-добре описва общността ти. Можеш да я промениш по всяко време.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Основен език';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Езикът, който общността ти говори най-често. Използва се за филтриране на резултатите в „Разглеждане“.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Описание';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Опиши за какво е общността ти';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Изисква се описание.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Описанието трябва да е поне $minLength знака.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Описанието трябва да е до $maxLength знака.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Персонализирани етикети';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'До $maxTags етикета помагат на хората да открият общността ти. Те се показват, когато хората търсят в „Разглеждане“.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Добави етикет и натисни Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Добавяне';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Премахване на етикет $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Етикетът не можа да бъде добавен';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Етикетите трябва да са от 2 до $maxLength знака и да съдържат само букви и цифри.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Можеш да добавиш най-много $maxTags етикета.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Приложи';

  @override
  String get guildSettingsDiscoverySave => 'Запазване';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Оттегляне';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Заявлението за „Разглеждане“ е изпратено';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Обявата в „Разглеждане“ е актуализирана';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Заявлението за „Разглеждане“ е оттеглено';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Неуспешно оттегляне на заявлението';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Опитай отново след малко.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Търсене по потребителско име или ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count членове';
  }

  @override
  String get guildMembersRecentTitle => 'Нови членове';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Показване на $displayedCount от общо $totalCount членове';
  }

  @override
  String get guildMembersSort => 'Сортиране';

  @override
  String get guildSettingsMembersSortNewest => 'Първо най-новите';

  @override
  String get guildMembersSortOldest => 'Първо най-старите';

  @override
  String get guildMembersColumnName => 'Име';

  @override
  String get guildMembersColumnMemberSince => 'Член от';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'В $productName от';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Начин на присъединяване';

  @override
  String get guildMembersColumnRoles => 'Роли';

  @override
  String get guildMembersFilterMemberSince =>
      'Филтриране по дата на присъединяване';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Филтриране по дата на създаване на акаунт';

  @override
  String get guildMembersFilterJoinMethod =>
      'Филтриране по метод на присъединяване';

  @override
  String get guildMembersFilterRoles => 'Филтриране по роли';

  @override
  String get guildMembersFilterAll => 'Всички';

  @override
  String get guildMembersFilterPast1Hour => 'Последният час';

  @override
  String get guildMembersFilterPast24Hours => 'Последните 24 часа';

  @override
  String get guildMembersFilterPast7Days => 'Последните 7 дни';

  @override
  String get guildMembersFilterPast2Weeks => 'Последните 2 седмици';

  @override
  String get guildMembersFilterPast3Weeks => 'Последните 3 седмици';

  @override
  String get guildMembersFilterPast4Weeks => 'Последните 4 седмици';

  @override
  String get guildMembersFilterPast3Months => 'Последните 3 месеца';

  @override
  String get guildMembersFilterCustomRange => 'Персонализиран период...';

  @override
  String get guildMembersDateRangeTitle => 'Персонализиран период';

  @override
  String get guildMembersDateAfter => 'След дата';

  @override
  String get guildMembersDateBefore => 'Преди дата';

  @override
  String get guildMembersClearAll => 'Изчистване на всичко';

  @override
  String get guildMembersRowsPerPage => 'Редове на страница';

  @override
  String get guildMembersEmptySearch => 'Няма съвпадения с търсенето.';

  @override
  String get guildMembersLoadError =>
      'Възникна грешка при зареждане на членовете. Опитай отново по-късно.';

  @override
  String get guildMembersIndexing => 'Индексиране на членове…';

  @override
  String get guildMembersJoinSourceCreator => 'Създател на общността';

  @override
  String get guildMembersJoinSourceInvite => 'Покани';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Покана ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Поканен от $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Персонализиран URL адрес';

  @override
  String get guildMembersJoinSourceBotInvite => 'Покана за бот';

  @override
  String get guildMembersJoinSourcePlatformAdmin =>
      'Администратор на платформата';

  @override
  String get guildMembersJoinSourceDiscovery => 'Разглеждане';

  @override
  String get guildMembersJoinMethodUnknown => 'Неизвестен';

  @override
  String get guildMembersCommunityOwner => 'Собственик на общността';

  @override
  String get guildMembersViewAllRoles => 'Преглед на всички роли';

  @override
  String get guildMembersJoinedJustNow => 'Току-що';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count минути',
      one: 'преди $count минута',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'преди $count часа',
      one: 'преди $count час',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Членове';

  @override
  String get guildSettingsInvitesTitle => 'Покани';

  @override
  String get guildSettingsInvitesDescription =>
      'Преглед на всички покани за тази общност. За да създадеш нова покана, отиди в канал и използвай бутона за покана.';

  @override
  String get guildSettingsInvitesEmpty => 'Няма линкове за покани';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Тази общност все още няма линкове за покани. Отиди в канал и създай покана, за да поканиш хора.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Неуспешно зареждане на покани';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Възникна грешка при зареждането на поканите. Опитай отново.';

  @override
  String get guildSettingsInvitesTryAgain => 'Опитай отново';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Показване на дата на създаване вместо дата на изтичане';

  @override
  String get guildSettingsInvitesPauseInvites => 'Спиране на поканите';

  @override
  String get guildSettingsInvitesEnableInvites => 'Разрешаване на покани';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Спиране на поканите за тази общност';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Разрешаване на покани за тази общност';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Да спра ли поканите? Новите потребители няма да могат да се присъединяват чрез линкове за покани, докато не ги активираш отново. Това няма да засегне съществуващите членове.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Да се активират ли поканите? Потребителите отново ще могат да се присъединяват към тази общност чрез линкове за покани.';

  @override
  String get guildSettingsInvitesPause => 'Пауза';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Поканите за тази общност са на пауза.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Поканите са на пауза, защото $productName откри потенциална атака. Нови потребители не могат да се присъединят в момента.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Поканил:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Канал:';

  @override
  String get guildSettingsInvitesLabelCode => 'Код:';

  @override
  String get guildSettingsInvitesLabelUses => 'Използвания:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Създадена:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Изтича:';

  @override
  String get guildSettingsInvitesUnknown => 'Неизвестен';

  @override
  String get guildSettingsInvitesNoCategory => 'Без категория';

  @override
  String get guildSettingsInvitesExpired => 'Изтекло';

  @override
  String get guildSettingsInvitesNever => 'Никога';

  @override
  String get guildSettingsInvitesCopyLink => 'Копирай линк за покана';

  @override
  String get guildSettingsInvitesRevoke => 'Отмени поканата';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Поканата не можа да бъде отменена';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Възможно е линкът все още да работи. Опитай отново след малко.';

  @override
  String get guildSettingsBansDescription =>
      'Преглед и управление на забранените потребители.';

  @override
  String get guildSettingsBansSearchHint => 'Търсене на забрани';

  @override
  String get guildSettingsBansEmpty => 'Няма забранени потребители.';

  @override
  String get guildSettingsBanExpiresLabel => 'Изтича';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Няма забрани, отговарящи на търсенето ти.';

  @override
  String get guildSettingsBanDetailsTitle => 'Подробности за забраната';

  @override
  String get guildSettingsBanViewDetails => 'Преглед на подробности';

  @override
  String get guildSettingsBannedOn => 'Дата на забраната';

  @override
  String get guildSettingsBannedBy => 'Наложена от';

  @override
  String get guildSettingsRevokeBanTitle => 'Отмени забраната';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Сигурни ли сте, че искате да отмените забраната за $displayName? Той/тя ще може да се присъедини отново към общността.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Премахнахме забраната за $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Настройки на общността';

  @override
  String get guildSettingsDeleteCommunity => 'Изтриване на общност';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Наистина ли искаш да изтриеш тази общност? Това действие не може да бъде отменено. Всички канали, съобщения и настройки ще бъдат изтрити завинаги.';

  @override
  String get guildSettingsCommunityDeleted => 'Общността е изтрита';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Неуспешно изтриване на тази общност';

  @override
  String get guildSettingsCategoryExpressions => 'Изрази';

  @override
  String get guildSettingsCategoryCommunity => 'Общност';

  @override
  String get guildSettingsCategoryIntegrations => 'Интеграции';

  @override
  String get guildSettingsCategoryPeople => 'Хора';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Брандиране';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Актуализирайте иконата, името, банера и фоновото изображение за покани';

  @override
  String get guildSettingsOverviewBannerUpload => 'Качване на банер';

  @override
  String get guildSettingsOverviewIdleTitle => 'Настройки за неактивност';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Настройте AFK канал и време за изчакване';

  @override
  String get guildSettingsOverviewSystemTitle =>
      'Системни и приветствени съобщения';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Изберете дестинация за системни съобщения и съобщения за добре дошли';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Известия по подразбиране';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Общности с над 250 души се превключват на настройката „само споменавания“. Първоначалната ти настройка се запазва и ще бъде възстановена, ако общността спадне под 250 членове.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Разрешаване на гъвкави имена на текстови канали';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Скрий короната на собственика на общността';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Разкачен банер';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Показва банера в собствен раздел под заглавката на общността.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Качване на икона';

  @override
  String get guildSettingsOverviewRemoveImage => 'Премахване';

  @override
  String get guildSettingsOverviewSplashTitle => 'Фон на поканата';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Фон на вградения елемент в чата';

  @override
  String get guildSettingsOverviewUploadBackground => 'Качване на фон';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Няма банер на общността';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Няма фон на поканата';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Преглед';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Виж как изглежда поканата ти за посетителите.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Имена на текстови канали';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Корона на собственика на общността';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Настройте дали иконата на корона се показва до собственика на общността';

  @override
  String get guildSettingsSplashCardAlignment => 'Подравняване на картата';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Център';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Ляво';

  @override
  String get guildSettingsSplashAlignmentRight => 'Дясно';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Прилага се само на широки екрани.';

  @override
  String get permissionReadMessageHistory =>
      'Четене на историята на съобщенията';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Промени какво могат да виждат потребители без $permission';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Използвайте отделен прозорец, за да зададете дата за праг на историята на съобщенията за членове, които нямат разрешение $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Отваряне на настройките за праг на историята на съобщенията';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Праг на историята на съобщенията';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Включване на прага на историята на съобщенията';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Гранична дата';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Членове без история на прочетените съобщения могат да виждат съобщения, изпратени след тази дата.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Прагът на историята на съобщенията е актуализиран';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Позволява главни букви и интервали в имената на текстовите канали. Когато е изключено, имената се ограничават до малки букви, тирета и долни черти.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Скрива иконата с корона до собственика на общността на всички места.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Анимираните икони изискват функцията за общността „Анимирани икони“.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Анимираните банери изискват функцията за анимирани банери на общността.';

  @override
  String get guildSettingsAfkChannel => 'AFK канал за неактивни';

  @override
  String get guildSettingsAfkChannelHint =>
      'Премествай членовете в този канал, когато са неактивни.';

  @override
  String get guildSettingsNoAfkChannel => 'Няма AFK канал';

  @override
  String get guildSettingsAfkTimeout => 'Таймаут за AFK';

  @override
  String get guildSettingsAfkTimeout1Min => '1 минута';

  @override
  String get guildSettingsAfkTimeout5Min => '5 минути';

  @override
  String get guildSettingsAfkTimeout15Min => '15 минути';

  @override
  String get guildSettingsAfkTimeout30Min => '30 минути';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 час';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds секунди';
  }

  @override
  String get guildSettingsSystemChannel => 'Целеви канал';

  @override
  String get guildSettingsSystemChannelHint =>
      'Добре дошли и системните съобщения ще се показват тук.';

  @override
  String get guildSettingsNoSystemChannel => 'Няма системен канал';

  @override
  String get guildSettingsHideJoinMessages =>
      'Скрий съобщенията за присъединяване';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Скрива съобщенията за присъединяване в избрания канал.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Настройки за известия по подразбиране';

  @override
  String get guildSettingsNotificationsAll => 'Всички съобщения';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Известия за всички съобщения';

  @override
  String get guildSettingsNotificationsMentions => 'Само споменавания';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Известия само при споменавания';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Максимум 10 MB. Минимум: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Максимум 10 MB. Минимум: 960×540px (16:9). Показва се в покани в чата.';

  @override
  String get guildSettingsModerationContentFilterTitle =>
      'Филтриране на съдържание';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Автоматично проверяване на съобщенията за изрично съдържание в канали, които не са маркирани за съдържание за възрастни.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Общностите, включени в „Разглеждане“, трябва да сканират съобщенията от всички членове. Не можеш да промениш тази настройка, докато общността ти е включена в „Разглеждане“.';

  @override
  String get guildSettingsContentFilterOff => 'Изкл';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Нека общността се самомодерира';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Филтриране на членове без роли';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Препоръчително за повечето общности';

  @override
  String get guildSettingsContentFilterAll => 'Филтриране на всички';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Максимална защита за пространства, подходящи за семейството';

  @override
  String get guildSettingsContentWarningToggle =>
      'Показване на предупреждение за съдържание';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Превключва подкана за съгласие преди влизане във всеки канал.';

  @override
  String get guildSettingsContentWarningText =>
      'Персонализиран текст за предупреждение';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Тук има чувствително съдържание.';

  @override
  String get guildSettingsModeration2faTitle =>
      'Изискване за двуфакторно удостоверяване';

  @override
  String get guildSettingsModeration2faDescription =>
      'Изискване на двуфакторно удостоверяване за модераторите, преди да могат да забраняват, изключват, временно ограничават или изтриват съобщения.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Изискване на двуфакторно удостоверяване за модераторски действия';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Включи двуфакторното удостоверяване в акаунта си, за да промениш тази настройка';

  @override
  String get guildSettingsEmojiSearchHint => 'Търсене на емоджита';

  @override
  String get guildSettingsEmojiUploadTitle => 'Качване на емоджи';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Слотове за емоджита';

  @override
  String get guildSettingsEmojiDropZone =>
      'Плъзни и пусни файлове с емоджита тук';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Неуспешно зареждане на емоджита. Опитай отново по-късно.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Няма емоджита, отговарящи на търсенето ти.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Достигна максималния брой емоджита. Изтрий някои от съществуващите, за да освободиш място.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Имената на емоджитата трябва да съдържат поне 2 знака и могат да използват букви, цифри и долни черти. Емоджитата трябва да са под $maxSize. Статичните изображения се преоразмеряват до 128x128 пиксела и автоматично се компресират. Анимираните емоджита и SVG файловете вече трябва да отговарят на изискванията за размер.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Някои емоджита не можаха да бъдат добавени';

  @override
  String get guildSettingsEmojiRenameTitle => 'Преименуване на емоджи';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 знака, букви, цифри, долни черти.';

  @override
  String get guildSettingsEmojiColumnName => 'Име';

  @override
  String get guildSettingsEmojiColumnUploader => 'Качено от';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Изтриване на емоджи';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Изтрий :$name:? Това не може да бъде отменено.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Изтриване на това емоджи от хранилището и CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Името на емоджито трябва да е поне 2 знака';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Името на емоджито трябва да е най-много 32 знака';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Невалидно име на емоджи';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Неуспешно преименуване на това емоджи';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Неуспешно изтриване на емоджито';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Позволяване на други да клонират емоджитата ви';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Когато е активирано, членове на други общности могат да използват пряката \"Клониране\" с едно докосване в приложението за вашите персонализирани емотикони. Това не им пречи да запазят изображението и да го качат сами.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Позволяване на други да клонират стикерите ви';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Когато е активирано, членове на други общности могат да използват пряката \"Клониране\" с едно докосване в приложението за вашите персонализирани стикери. Това не им пречи да запазват изображението и да го качват сами.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Само членове с разрешението „$permission“ могат да променят това.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Неуспешно актуализиране на клонирането на емоджита';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Неуспешно актуализиране на клонирането на стикери';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Неанимирани емотикони ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Анимирани емотикони ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Търсене на стикери';

  @override
  String get guildSettingsStickerSlotsTitle => 'Слотове за стикери';

  @override
  String get guildSettingsStickerUploadTitle => 'Качване на стикер';

  @override
  String get guildSettingsStickerDropZone =>
      'Плъзни и пусни файл със стикер тук (един по един)';

  @override
  String get guildSettingsStickerDensity => 'Плътност на стикерите';

  @override
  String get guildSettingsStickerDensityCozy => 'Уютен';

  @override
  String get guildSettingsStickerDensityCompact => 'Компактен';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Неуспешно зареждане на стикери';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Възникна грешка при зареждането на стикерите. Опитай отново.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Няма стикери, отговарящи на търсенето ти.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Достигна максималния брой стикери. Изтрий някои от съществуващите, за да освободиш място.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Стикерите се запазват в размер 320x320 пиксела и трябва да са под $maxSize. Статичните изображения се преоразмеряват и компресират автоматично. Анимираните стикери и SVG файловете трябва да се вместват в ограничението още при качването.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Добавяне на стикер';

  @override
  String get guildSettingsStickerEditTitle => 'Редактиране на стикер';

  @override
  String get guildSettingsStickerNameLabel => 'Име';

  @override
  String get guildSettingsStickerNameHint => 'Моят страхотен стикер';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Описание';

  @override
  String get guildSettingsStickerDescriptionHint => 'Опиши стикера';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Етикети ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Добавяне на етикет';

  @override
  String get guildSettingsStickerTagAdd => 'Добавяне';

  @override
  String get guildSettingsStickerNameRequired => 'Името е задължително';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Името трябва да е поне 2 знака';

  @override
  String get guildSettingsStickerNameTooLong => 'Името трябва да е до 30 знака';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Описанието трябва да е до 500 знака';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Стикерът не можа да бъде създаден';

  @override
  String get guildSettingsStickerDeleteTitle => 'Изтриване на стикер';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Изтрий \"$name\"? Това действие не може да бъде отменено.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Изтриване на този стикер от хранилището и CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Не успях да изтрия този стикер';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'За да създадете уебкука, отворете $channelSettingsPath. Все още можете да редактирате и организирате всички съществуващи уебкуки тук.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Забранени потребители';

  @override
  String get guildSettingsInvitesTableInviter => 'Поканил';

  @override
  String get guildSettingsInvitesTableChannel => 'Канал';

  @override
  String get guildSettingsInvitesTableCode => 'Код';

  @override
  String get guildSettingsInvitesTableUses => 'Използвания';

  @override
  String get guildSettingsInvitesTableCreated => 'Създадена';

  @override
  String get guildSettingsInvitesTableExpires => 'Изтича';

  @override
  String get guildSettingsAuditLogFilterUser => 'Филтриране по потребител';

  @override
  String get guildSettingsAuditLogFilterAction => 'Филтриране по действие';

  @override
  String get createDm => 'Създаване на DM';

  @override
  String get createGroupDm => 'Създаване на групово DM';

  @override
  String get createDmNewMessage => 'Ново съобщение';

  @override
  String get createDmSelectFriends => 'Избери приятели';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Избери приятели, на които да пишеш.';

  @override
  String get createDmSearchFriends => 'Търсене на приятели';

  @override
  String get createDmNoFriendsFound => 'Няма намерени приятели';

  @override
  String get createDmNoFriendsYet => 'Все още нямаш приятели';

  @override
  String get createDmClaimToStartDms => 'Заяви акаунта си, за да започваш DM.';

  @override
  String get createDmVerifyToStartDms =>
      'Потвърди имейла си, за да започнеш DM.';

  @override
  String get createDmVerifyYourEmail => 'Потвърди имейла си';

  @override
  String get createDmNewGroup => 'Нова група';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Създаване на нова група с $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Потвърди новата група';

  @override
  String get createDmCreateNewGroup => 'Създаване на нова група';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Премахване на $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Вече имаш група с тези потребители. Наистина ли искаш да създадеш нова? Няма проблем и така!';

  @override
  String get createDmNoActivityYet => 'Все още няма активност';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Някои потребители не могат да бъдат добавени';

  @override
  String get createDmCreateWithoutThem => 'Създаване без тях';

  @override
  String get createDmUnaddableIntro =>
      'Следните хора не могат да бъдат добавени към това групово DM:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Създаване на групов личен разговор с останалите $count получател(и) и пропускане на останалите?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Няма останали получатели, с които да създадеш групово DM.';

  @override
  String get createDmUnaddableUserNotFound => 'Потребителят не е намерен';

  @override
  String get createDmUnaddableBlocked =>
      'Не можеш да изпратиш съобщение на този потребител';

  @override
  String get createDmUnaddableNotFriends => 'Не е в списъка ти с приятели';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Не разрешава добавяне в групови DM';

  @override
  String get dmListMessagesTitle => 'Съобщения';

  @override
  String get dmListDirectMessagesTitle => 'Директни съобщения';

  @override
  String get dmListFriendsButton => 'Приятели';

  @override
  String get keybindsSearchShortcuts => 'Търсене на клавишни комбинации';

  @override
  String get keybindSectionDefaults => 'По подразбиране';

  @override
  String get keybindSectionMessages => 'Съобщения';

  @override
  String get keybindSectionNavigation => 'Навигация';

  @override
  String get keybindSectionDragAndDrop => 'Плъзгане и пускане';

  @override
  String get keybindSectionChat => 'Чат';

  @override
  String get keybindSectionVoiceAndVideo => 'Глас и видео';

  @override
  String get keybindSectionMisc => 'Разни';

  @override
  String get keybindActionShowShortcutsList =>
      'Показване на списъка с клавишни комбинации';

  @override
  String get keybindActionCopyText => 'Копирай текста';

  @override
  String get keybindActionMarkUnread => 'Маркирай като непрочетено';

  @override
  String get keybindActionFocusTextarea => 'Фокусиране на текстовото поле';

  @override
  String get keybindActionSwitchCommunities => 'Превключване между общности';

  @override
  String get keybindActionSwitchChannels => 'Превключване между канали';

  @override
  String get keybindActionHistoryBack =>
      'Назад в историята на прегледаните канали';

  @override
  String get keybindActionHistoryForward =>
      'Напред в историята на прегледаните канали';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Прескачане между непрочетени канали';

  @override
  String get keybindActionJumpMentionChannels =>
      'Прескачане между непрочетени канали със споменавания';

  @override
  String get keybindActionJumpCurrentCall => 'Към текущия разговор';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Превключване между последната общност и DM';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Превключване към предишна общност или DM';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Превключване към следваща общност или DM';

  @override
  String get keybindActionGoToDms => 'Към директни съобщения';

  @override
  String get keybindActionGoToFirstCommunity => 'Към първата общност';

  @override
  String get keybindActionGoToSecondCommunity => 'Към втората общност';

  @override
  String get keybindActionGoToThirdCommunity => 'Към третата общност';

  @override
  String get keybindActionGoToFourthCommunity => 'Към четвъртата общност';

  @override
  String get keybindActionGoToFifthCommunity => 'Към петата общност';

  @override
  String get keybindActionGoToSixthCommunity => 'Към шестата общност';

  @override
  String get keybindActionGoToSeventhCommunity => 'Към седмата общност';

  @override
  String get keybindActionGoToEighthCommunity => 'Към осмата общност';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Показване/скриване на бързия превключвател';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Създаване на общност или присъединяване към съществуваща';

  @override
  String get keybindActionStartDragAndDrop => 'Започване на плъзгане и пускане';

  @override
  String get keybindActionMove => 'Премести';

  @override
  String get keybindActionDropItem => 'Пускане на елемента';

  @override
  String get keybindActionCancel => 'Отказ';

  @override
  String get keybindActionMarkCommunityRead =>
      'Маркирай общността като прочетена';

  @override
  String get keybindActionMarkChannelRead => 'Маркирай канала като прочетен';

  @override
  String get keybindActionStartGroupDm => 'Започване на групово DM';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Показване/скриване на закачените съобщения';

  @override
  String get keybindActionToggleInbox => 'Показване/скриване на входящите';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Маркирай най-горния канал във входящите като прочетен';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Маркирай всички канали във входящите като прочетени';

  @override
  String get keybindActionToggleMemberList =>
      'Показване/скриване на списъка с членове или гласовия чат';

  @override
  String get keybindActionToggleEmojiPicker =>
      'Показване/скриване на избора на емоджита';

  @override
  String get keybindActionToggleGifPicker =>
      'Показване/скриване на избора на GIF файлове';

  @override
  String get keybindActionToggleStickerPicker =>
      'Показване/скриване на избора на стикери';

  @override
  String get keybindActionScrollChatUp => 'Превъртане на чата нагоре';

  @override
  String get keybindActionScrollChatDown => 'Превъртане на чата надолу';

  @override
  String get keybindActionJumpOldestUnread =>
      'Към най-старото непрочетено съобщение';

  @override
  String get keybindActionFocusComposer => 'Фокусиране на текстовото поле';

  @override
  String get keybindActionUploadFile => 'Качване на файл';

  @override
  String get keybindActionCopyChannelLink => 'Копирай линка към канала';

  @override
  String get keybindActionToggleSavedMedia =>
      'Показване/скриване на запазените медии';

  @override
  String get keybindActionSendVoiceMessage => 'Изпращане на гласово съобщение';

  @override
  String get keybindActionAnswerCall => 'Отговаряне на входящото повикване';

  @override
  String get keybindActionDeclineCall => 'Отхвърляне на входящото повикване';

  @override
  String get keybindActionStartDmCall => 'Започване на разговор в DM или група';

  @override
  String get keybindActionToggleSoundboard =>
      'Показване/скриване на панела със звуци';

  @override
  String get keybindActionToggleCompactCallView =>
      'Разгъване или свиване на компактен изглед на разговор';

  @override
  String get keybindActionPushToTalkPriority =>
      'Натисни и говори (приоритетно)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Приоритет на гласовата активност';

  @override
  String get keybindActionOpenHelp => 'Отваряне на помощта';

  @override
  String get keybindActionSearchMessages => 'Търсене в съобщенията';

  @override
  String get keybindActionOpenContextMenu => 'Отваряне на контекстното меню';

  @override
  String get keybindActionOpenSettings => 'Отваряне на настройките';

  @override
  String get keybindActionOpenThemeStudio =>
      'Отваряне на студиото за теми в изскачащ прозорец';

  @override
  String get keybindActionZoomIn => 'Увеличаване';

  @override
  String get keybindActionZoomOut => 'Намаляване';

  @override
  String get keybindActionZoomReset => 'Възстановяване на мащаба';

  @override
  String get clipboardPasteFailed =>
      'Не успях да поставя. Буферът за обмен е празен или блокиран за това приложение.';

  @override
  String get homeQuickActionDms => 'Лични съобщения';

  @override
  String get assistantNeedsLogin => 'Open the app and sign in first.';

  @override
  String get assistantNotInVoice => 'Не сте в разговор.';

  @override
  String get assistantNotFound => 'Couldn\'t find that.';

  @override
  String get assistantDmsDisabled =>
      'Директните съобщения са деактивирани в този екземпляр.';

  @override
  String get assistantFailed => 'Couldn\'t complete that.';

  @override
  String get assistantOkMuted => 'Микрофонът е изключен.';

  @override
  String get assistantOkUnmuted => 'Микрофонът е включен.';

  @override
  String get assistantOkLeftVoice => 'Напуснахте гласовия канал.';

  @override
  String get assistantOkJoinedVoice => 'Присъединяване към гласовия канал.';

  @override
  String get assistantOkStartedCall => 'Започвам разговора.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Статусът е зададен на $status.';
  }

  @override
  String get assistantOkOpened => 'Opening the app.';

  @override
  String get assistantOkMessageSent => 'Съобщението е изпратено.';

  @override
  String get assistantOkCustomStatusSet =>
      'Персонализираният статус е актуализиран.';

  @override
  String get assistantOkCustomStatusCleared =>
      'Персонализираният статус е изчистен.';

  @override
  String get guildNavbarAnnouncementChannel => 'Канал за обявления';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Публикувайте актуализации, които други общности могат да следват в собствените си канали';

  @override
  String get channelDetailsAnnouncementChannel => 'Канал за обявления';

  @override
  String get channelSettingsAnnouncementChannel => 'Канал за обявления';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Позволява на други общности да следват този канал и да получават копия на това, което публикувате.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Да спре ли да бъде канал за обявления?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count канала следват този канал. Ако го преобразувате в текстов канал, тези следвания ще бъдат премахнати.',
      one:
          '$count канал следва този канал. Ако го преобразувате в текстов канал, това следване ще бъде премахнато.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Ако преобразувате този канал в текстов канал, никой канал вече няма да го следва.';

  @override
  String get channelSettingsConvertChannel => 'Преобразуване';

  @override
  String get channelSettingsConvertFailed =>
      'Не успяхме да преобразуваме този канал';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Други канали все още следват този канал. Премахнете тези следвания, преди да го преобразувате.';

  @override
  String get channelMenuFollow => 'Следвай канала';

  @override
  String get channelFollowTitle => 'Следвай този канал';

  @override
  String get channelFollowBody =>
      'Изберете къде да отиват публикуваните съобщения. Можете да прекратите проследяването по всяко време в Настройки на общността → Уебхукове.';

  @override
  String get channelFollowCommunity => 'Общност';

  @override
  String get channelFollowChannel => 'Канал';

  @override
  String get channelFollowAgeWarning =>
      'Това е канал с възрастово ограничение. Актуализациите могат да отиват само в канали с възрастово ограничение.';

  @override
  String get channelFollowContentWarning =>
      'Този канал има предупреждение за съдържание. Актуализациите могат да отиват само в канали с предупреждение за съдържание или възрастово ограничение.';

  @override
  String get channelFollowHiddenHint =>
      'Общностите и каналите, където не можете да управлявате уебхукове, са скрити.';

  @override
  String get channelFollowEmpty =>
      'Не можете да управлявате уебхукове в никоя общност. Помолете администратор да следва този канал.';

  @override
  String get channelFollowSubmit => 'Следвай';

  @override
  String get channelFollowFailed => 'Неуспешно следване на този канал.';

  @override
  String get channelFollowSuccessTitle => 'Актуализациите са на път!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Съобщенията, публикувани в $sourceName, ще се показват в #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Разбрано!';

  @override
  String get channelFollowBarrier =>
      'Следвайте този канал, за да получавате тези обявления в канал по ваш избор.';

  @override
  String get channelHeaderFollow => 'Следвай канала';

  @override
  String get chatMessagePublish => 'Публикувай';

  @override
  String get chatMessagePublished => 'Публикувано';

  @override
  String get chatMessagePublishConfirmTitle => 'Публикуване на съобщение?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Това ще изпрати копие до всеки канал, който следва този.';

  @override
  String get chatMessagePublishedToast => 'Съобщението е публикувано';

  @override
  String get chatMessageAlreadyPublished =>
      'Това съобщение вече е публикувано.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Неуспешно публикуване на това съобщение';

  @override
  String get chatMessagePublishFailedBody =>
      'Нещо се обърка. Опитайте отново след малко.';

  @override
  String get chatMessagePublishLimitTitle => 'По-бавно';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Можете да публикувате отново след $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Публикувате твърде бързо. Опитайте отново след малко.';

  @override
  String get chatMessageDeletePublished =>
      'Това също премахва копията, които са били изпратени до канали, следващи този.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Редактиране на публикувано съобщение?';

  @override
  String get chatMessageEditPublishedBody =>
      'Това актуализира копията, които бяха изпратени до каналите, следващи този.';

  @override
  String get chatMessageEditPublishedSave => 'Запазване';

  @override
  String get chatMessageEditLimitTitle => 'По-бавно';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Можете да редактирате това публикувано съобщение отново след $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Редактирате това публикувано съобщение твърде бързо. Опитайте отново след малко.';

  @override
  String get chatMessageOriginalDeleted => '[Оригиналното съобщение е изтрито]';

  @override
  String get userTagCommunity => 'Общност';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username настрои този канал да следва $source. Публикуваните там съобщения ще се показват тук.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username настрои този канал да следва $source.';
  }

  @override
  String get publishNudgeNotSent => 'Все още не е изпратено до последователи.';

  @override
  String get publishNudgeHideForever => 'Не показвай повече';

  @override
  String get publishNudgeDismiss => 'Скрий';

  @override
  String get channelSettingsFollowedChannels => 'Следвани канали';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Канали за обявления, които този канал следва. Прекратете следването, за да спрете да получавате копия.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Канали за обявления, следвани от канали в тази общност.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'От $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Актуализациите са на пауза, защото изходният канал вече не е наличен.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Да се прекрати ли следването на $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Този канал ще спре да получава копия от онзи канал за обявления.';

  @override
  String get channelSettingsUnfollow => 'Прекрати следването';

  @override
  String get crosspostCommunityTitle => 'Общност';

  @override
  String get crosspostGoToCommunity => 'Към общността';

  @override
  String get crosspostJoinCommunity => 'Присъединяване към общността';

  @override
  String get crosspostSourceFailed =>
      'Не успяхме да заредим тази общност. Опитайте отново след малко.';

  @override
  String crosspostMembers(int count) {
    return '$count членове';
  }

  @override
  String crosspostOnline(int count) {
    return '$count онлайн';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минути',
      one: '$count минута',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунди',
      one: '$count секунда',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Неподдържан тип канал';

  @override
  String get channelUnsupportedBody =>
      'Тази версия на приложението не поддържа този тип канал.';

  @override
  String get channelDetailsUnsupportedChannel => 'Неподдържан канал';

  @override
  String get forumChannelTypeForum => 'Форум';

  @override
  String get forumChannelTypeForumDescription =>
      'Публикации, организирани по тема и етикети';

  @override
  String get forumChannelTypeMedia => 'Медия';

  @override
  String get forumChannelTypeMediaDescription =>
      'Публикации, изградени около изображения и видеоклипове';

  @override
  String get forumNewPost => 'Нова публикация';

  @override
  String get forumNewMediaPost => 'Нова медийна публикация';

  @override
  String get forumSearchPosts => 'Търсене в публикации';

  @override
  String get forumViewOptions => 'Сортиране и изглед';

  @override
  String get forumSearchIndexing =>
      'Търсенето все още се подготвя за тази общност. Публикациите ще се появят тук веднага щом е готово.';

  @override
  String get forumNoPosts => 'Все още няма публикации';

  @override
  String get forumNoPostsHint => 'Бъди първият, който ще започне разговор тук.';

  @override
  String get forumNoSearchResults =>
      'Няма публикации, отговарящи на търсенето ти';

  @override
  String get forumNoSearchResultsHint =>
      'Опитай други думи или изчисти филтъра по етикети.';

  @override
  String get forumCreateFirstPost => 'Създай първата публикация';

  @override
  String get forumOlderPosts => 'По-стари публикации';

  @override
  String get forumPostsLoadFailed =>
      'Публикациите не можаха да бъдат заредени.';

  @override
  String get forumRetry => 'Опитай отново';

  @override
  String get forumPostPinned => 'Закачено';

  @override
  String get forumPostLocked => 'Заключена';

  @override
  String get forumPostArchived => 'Архивирана';

  @override
  String get forumPostNewBadge => 'Нови';

  @override
  String get forumPostStarterDeleted => 'Първоначалното съобщение е изтрито.';

  @override
  String get forumPostBlockedAuthor =>
      'Публикация от човек, когото си блокирал';

  @override
  String get threadBlockedAuthor => 'Нишка от човек, когото си блокирал';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нови съобщения',
      one: '$count ново съобщение',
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
  String get forumPostReact => 'Добави реакцията по подразбиране';

  @override
  String get forumOpenPost => 'Отвори публикацията';

  @override
  String get forumEditTags => 'Редактиране на етикети';

  @override
  String get forumSaveTags => 'Запази етикетите';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Избери до $count етикета.',
      one: 'Избери до $count етикет.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Закачи публикацията';

  @override
  String get forumUnpinPost => 'Откачи публикацията';

  @override
  String get forumMarkPostRead => 'Маркирай като прочетено';

  @override
  String get forumReportPost => 'Докладване на публикацията';

  @override
  String get forumCopyPostLink => 'Копирай линка';

  @override
  String get forumPostGuidelines => 'Насоки за публикуване';

  @override
  String get forumGuidelinesPlaceholder =>
      'Кажи на хората какво да публикуват тук и как да го правят.';

  @override
  String get forumPostTitle => 'Заглавие';

  @override
  String get forumPostMessage => 'Съобщение';

  @override
  String get forumPostMessagePlaceholder =>
      'Напиши първото съобщение на публикацията си';

  @override
  String get forumPostMediaPlaceholder => 'Добави надпис';

  @override
  String get forumPostTags => 'Етикети';

  @override
  String get forumPostTagsRequired => 'Етикети (задължително)';

  @override
  String get forumPostAddMedia => 'Добави медия';

  @override
  String get forumPostAddFile => 'Добави файл';

  @override
  String get forumPostRemoveAttachment => 'Премахване на прикачен файл';

  @override
  String get forumPostSubmit => 'Публикувай';

  @override
  String get forumPostTitleRequired => 'Дай заглавие на публикацията си.';

  @override
  String get forumPostMediaRequired =>
      'Добави поне едно изображение или видео, за да публикуваш тук.';

  @override
  String get forumPostContentRequired => 'Напиши съобщение или добави файл.';

  @override
  String get forumSortLatestActivity => 'Последна активност';

  @override
  String get forumSortCreationTime => 'Дата на публикуване';

  @override
  String get forumLayoutList => 'Изглед в списък';

  @override
  String get forumLayoutGallery => 'Изглед в галерия';

  @override
  String get forumNewPostsUnread => 'Показвай нови публикации като непрочетени';

  @override
  String get forumNewPostsUnreadDescription =>
      'Маркирай този канал като непрочетен, когато някой създаде публикация.';

  @override
  String get forumPostSlowmode => 'Бавен режим за публикации';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Изчакване между създаването на публикации. „$bypassSlowmodePermissionLabel“ може да го заобиколи.';
  }

  @override
  String get forumMessageSlowmode => 'Бавен режим за съобщения в публикациите';

  @override
  String get forumMessageSlowmodeDescription =>
      'Бавен режим, прилаган към съобщенията в новите публикации.';

  @override
  String get forumDefaultAutoArchive => 'Скриване след неактивност';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Новите публикации се архивират след толкова време без активност.';

  @override
  String get forumDefaultReaction => 'Реакция по подразбиране';

  @override
  String get forumSetDefaultReaction => 'Избери емоджи';

  @override
  String get forumChangeDefaultReaction => 'Промени';

  @override
  String get forumRemoveDefaultReaction => 'Премахване';

  @override
  String get forumDefaultSortOrder => 'Подредба по подразбиране';

  @override
  String get forumDefaultLayout => 'Изглед по подразбиране';

  @override
  String get forumTagMatchSetting => 'Филтър по етикети';

  @override
  String get forumTagMatchSome => 'Съвпадение с който и да е избран етикет';

  @override
  String get forumTagMatchAll => 'Съвпадение с всички избрани етикети';

  @override
  String get forumRequireTag => 'Изисквай етикети';

  @override
  String get forumRequireTagDescription =>
      'Хората трябва да изберат поне един етикет, когато създават публикация.';

  @override
  String get forumHideMediaDownloads =>
      'Скриване на опциите за изтегляне на медии';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Скрий изтеглянето, отварянето в браузър и копирането на връзка за изображенията и видеоклиповете в публикациите.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Етикети ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Етикетите помагат на хората да намират и филтрират публикации. Само модераторите могат да поставят модерирани етикети.';

  @override
  String get forumCreateTag => 'Създаване на етикет';

  @override
  String get forumEditTag => 'Редактиране на етикет';

  @override
  String get forumSaveTag => 'Запази етикета';

  @override
  String get forumDeleteTag => 'Изтриване на етикет';

  @override
  String get forumTagName => 'Име на етикет';

  @override
  String get forumTagEmoji => 'Емоджи';

  @override
  String get forumTagRemoveEmoji => 'Премахни емоджито';

  @override
  String get forumTagModerated => 'Само модераторите могат да го поставят';

  @override
  String get forumTagModeratedDescription =>
      'Само членове, които могат да управляват нишки, могат да поставят или премахват този етикет.';

  @override
  String get forumTagModeratedBadge => 'Модериран';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Можеш да публикуваш отново след $seconds секунди.',
      one: 'Можеш да публикуваш отново след $seconds секунда.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Да се започне ли в P2P режим?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Аудиото и видеото се предават директно между участниците с по-малко забавяне. Другите участници могат да видят IP адреса ти. Могат да участват до $maxParticipants души. Който не може да се свърже директно, не може да участва, докато някой не превключи към стандартен разговор.';
  }

  @override
  String get voiceP2pStartConfirm => 'Започни в P2P режим';

  @override
  String get voiceP2pStartStandard => 'Започни стандартен разговор';

  @override
  String get voiceP2pJoinTitle => 'Да се присъединиш ли към P2P разговор?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Този разговор свързва участниците директно. Другите участници могат да видят IP адреса ти. Могат да участват до $maxParticipants души. Ако не можеш да се свържеш директно, няма да можеш да участваш, докато някой не превключи към стандартен разговор.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Този канал позволява само P2P разговори. Участниците се свързват директно и могат да видят IP адреса ти. Могат да участват до $maxParticipants души. Ако не можеш да се свържеш директно, няма да можеш да участваш.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Присъединяване';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Не питай отново, винаги се съгласявай';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Винаги приемай присъединяване към P2P разговори';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Присъединявай се към P2P разговори без питане. Другите участници могат да видят IP адреса ти.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Директна връзка. Аудиото и видеото са шифровани между участниците.';

  @override
  String get voiceP2pSwitchToStandard => 'Превключи към стандартен разговор';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Всички в разговора преминават към стандартен разговор през сървъра.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Не можа да се осъществи директна връзка. Напусни разговора или превключи всички към стандартен разговор.';

  @override
  String get voiceP2pUnavailableError =>
      'P2P разговорите в момента са недостъпни.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Този разговор е P2P и изисква съгласието ти, за да се присъединиш.';

  @override
  String get voiceChannelFullError => 'Този разговор е пълен.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Споделянето на екрана от това устройство не е налично в P2P разговори.';

  @override
  String get channelMenuJoinP2p => 'Започни P2P разговор';

  @override
  String get channelSettingsRtcP2pLabel => 'Само P2P разговори';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Участниците се свързват директно и могат да виждат IP адресите си един на друг. Всеки трябва да се съгласи, преди да се присъедини. Могат да участват до $maxParticipants души.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Не може да се осъществи директна връзка с $name';
  }

  @override
  String get favoritesRenameCategory => 'Преименуване на категория';

  @override
  String get friendAcceptFailedTitle =>
      'Поканата за приятелство не можа да бъде приета';

  @override
  String get friendAcceptUnavailable =>
      'Тази покана за приятелство вече не е налична. Обнови и опитай отново.';

  @override
  String get friendAcceptClaimToAccept =>
      'Завърши регистрацията, за да приемаш покани за приятелство.';

  @override
  String get friendAcceptFailedMessage =>
      'Поканата за приятелство не можа да бъде приета. Опитай отново.';

  @override
  String get friendCancelFailedTitle =>
      'Поканата за приятелство не можа да бъде отменена';

  @override
  String get friendIgnoreFailedTitle =>
      'Неуспешно игнориране на покана за приятелство';

  @override
  String get friendIgnoreFailedMessage =>
      'Поканата за приятелство не можа да бъде игнорирана. Опитай отново.';

  @override
  String get friendRemoveFailedTitle => 'Неуспешно премахване на приятел';

  @override
  String get friendRemoveFailedMessage =>
      'Този приятел не можа да бъде премахнат. Опитай отново.';

  @override
  String get userBlockFailedTitle => 'Потребителят не можа да бъде блокиран';

  @override
  String get userBlockSystemAccount => 'Този акаунт не може да бъде блокиран.';

  @override
  String get userBlockFailedMessage =>
      'Потребителят не можа да бъде блокиран. Опитай отново.';

  @override
  String get userUnblockFailedTitle =>
      'Потребителят не можа да бъде отблокиран';

  @override
  String get userUnblockFailedMessage =>
      'Потребителят не можа да бъде отблокиран. Опитай отново.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Да отмениш ли поканата за приятелство до $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Нещо се обърка';

  @override
  String get errorUnexpectedTryAgain =>
      'Възникна неочаквана грешка. Опитай отново.';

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
  String get errorMessagingPausedTitle => 'Изпращането на съобщения е на пауза';

  @override
  String get errorMessagingPausedMessage =>
      'Изпращането на съобщения от акаунта ти е на пауза. Погледни имейла си: остава само една бърза стъпка, за да продължиш.';

  @override
  String get errorFeatureDisabledTitle => 'Функцията е временно деактивирана';

  @override
  String get errorFeatureDisabledMessage =>
      'Тази функция е поставена на пауза. Опитай отново по-късно.';

  @override
  String get dmErrorStartConversationTitle =>
      'Неуспешно започване на разговора';

  @override
  String get dmErrorCannotMessageMessage =>
      'Може да не приемат съобщения от теб или вече да нямате обща общност.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Този потребител вече не съществува. Обнови и опитай отново.';

  @override
  String get dmErrorClaimMessage =>
      'Трябва да заявиш акаунта си, преди да можеш да започнеш директно съобщение.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Трябва да потвърдиш имейл адреса си, преди да можеш да започнеш директно съобщение.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Тази група има твърде много хора';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Добавил си повече хора, отколкото позволява едно групово DM. Премахни няколко и опитай отново.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Достигна лимита за групови DM';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Ти или някой, когото добавяш, вече има максималния брой отворени групови DM. Напусни едно и опитай отново.';

  @override
  String get groupDmAddFailedTitle => 'Неуспешно добавяне към групата';

  @override
  String get groupDmInviteFailedTitle =>
      'Неуспешно създаване на линк за покана';

  @override
  String get dmCloseFailedTitle => 'Неуспешно затваряне на DM';

  @override
  String get groupDmLeaveFailedTitle => 'Неуспешно напускане на групата';

  @override
  String get inviteJoinFailedTitle => 'Неуспешно присъединяване към общността';

  @override
  String get inviteErrorPausedMessage =>
      'Администраторите спряха поканите и в момента не можеш да се присъединиш.';

  @override
  String get inviteErrorAtCapacityTitle => 'Общността е пълна';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Тази общност е достигнала максималния си лимит за членове и в момента не приема нови членове.';

  @override
  String get inviteErrorPresenceTitle => 'Изисква се активна връзка';

  @override
  String get inviteErrorPresenceMessage =>
      'Временните покани изискват активна връзка. Провери връзката си и опитай отново.';

  @override
  String get inviteErrorBannedTitle => 'Наложена ти е забрана';

  @override
  String get inviteErrorBannedMessage =>
      'Наложена ти е забрана в тази общност и не можеш да се присъединиш.';

  @override
  String get inviteErrorIpBannedTitle => 'На IP адреса ти е наложена забрана';

  @override
  String get inviteErrorIpBannedMessage =>
      'На IP адреса ти е наложена забрана в тази общност и не можеш да се присъединиш.';

  @override
  String get inviteErrorClaimTitle => 'Изисква се потвърждение на акаунта';

  @override
  String get inviteErrorClaimMessage =>
      'Първо добави имейл и парола към акаунта си.';

  @override
  String get leaveCommunityFailedTitle => 'Неуспешно напускане на общността';

  @override
  String get leaveCommunityFailedMessage =>
      'В момента напускането не е възможно. Опитай отново след малко.';

  @override
  String get chatSendFailedTitle => 'Съобщението ти не беше изпратено';

  @override
  String get chatSendFailedMessage =>
      'Опитай да изпратиш съобщението си отново.';

  @override
  String get chatSendTooQuickTitle => 'Изпращаш съобщения твърде бързо';

  @override
  String get chatRateLimitedMessage =>
      'По-бавно — изчакай малко, преди да опиташ отново.';

  @override
  String get chatMatureContentTitle =>
      'Съдържанието за възрастни не е позволено';

  @override
  String get chatMatureContentGuildMessage =>
      'Този канал не е маркиран за съдържание за възрастни. Съдържание за възрастни може да се изпраща само в канали, маркирани за съдържание за възрастни. Помоли модератор да обнови този канал, ако е уместно.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Ти или човекът, с когото пишеш, сте избрали да блокирате чувствителни медии в директните съобщения. Всеки от вас може да промени това в $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Тази група не е маркирана за съдържание за възрастни. Собственикът на групата може да включи „Съдържание за възрастни“ в настройките на групата, ако всички в нея са навършили 18 години.';

  @override
  String get chatFileTooLargeTitle => 'Файлът е твърде голям';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Един или повече файлове, които се опитваш да качиш, надвишават максималния размер от $maxSize на файл.';
  }

  @override
  String get chatHeavyTitle => 'Леле, това е тежко';

  @override
  String get chatReactionsHeavyMessage =>
      'Това е доста тежко съобщение. Някои реакции трябва да бъдат премахнати, преди да можеш да добавиш още.';

  @override
  String get chatReactionTimedOut =>
      'Не можеш да добавяш нови реакции, докато си с наложено време за изчакване.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      one: '$count файл',
    );
    return 'Можеш да качваш само $_temp0 наведнъж. Опитай отново с по-малко файлове.';
  }

  @override
  String get chatEditTooQuickTitle => 'Редактираш съобщения твърде бързо';

  @override
  String get chatEditFailedMessage =>
      'Опитай да редактираш съобщението си отново.';

  @override
  String get chatDeleteTooQuickTitle => 'Изтриваш съобщения твърде бързо';

  @override
  String get chatDeleteTooQuickMessage =>
      'Изчакай малко, преди да изтриеш още съобщения.';

  @override
  String get chatDeleteFailedTitle => 'Съобщението не можа да бъде изтрито';

  @override
  String get chatDeleteFailedMessage => 'Опитай да изтриеш съобщението отново.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Прикаченият файл не можа да бъде изтрит';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Опитай отново да изтриеш този прикачен файл.';

  @override
  String get chatAltTextFailedTitle =>
      'Неуспешно актуализиране на алтернативния текст';

  @override
  String get chatAltTextUnknownMessage => 'Това съобщение вече не съществува.';

  @override
  String get chatAltTextNoPermission =>
      'Не можеш да редактираш това съобщение.';

  @override
  String get chatAltTextUnavailable =>
      'Редактирането е временно недостъпно. Опитай отново по-късно.';

  @override
  String get chatAltTextFailedMessage =>
      'Алтернативният текст не можа да бъде актуализиран. Опитай отново.';

  @override
  String get chatPinFailedTitle => 'Неуспешно закачане на съобщението';

  @override
  String get chatUnpinFailedTitle => 'Неуспешно откачане на съобщението';

  @override
  String get chatPinFailedMessage => 'Нещо се обърка. Опитай отново по-късно.';

  @override
  String get chatPinBlockedMessage =>
      'В момента не можеш да взаимодействаш с този потребител.';

  @override
  String get bookmarkLimitTitle => 'Достигнат лимит за отметки';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отметки',
      one: '$count отметка',
    );
    return 'Достигна лимита от $_temp0. Премахни една, за да добавиш друга.';
  }

  @override
  String get savedMediaLimitTitle => 'Достигнат е лимитът за запазени медии';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запазени медийни файла',
      one: '$count запазен медиен файл',
    );
    return 'Достигна лимита от $_temp0. Премахни един, за да добавиш друг.';
  }

  @override
  String get errorContentBlockedTitle => 'Съдържанието е блокирано';

  @override
  String get errorContentBlockedMessage =>
      'Действието ти не можа да бъде извършено, защото беше отбелязано от системите ни за безопасност. Ако смяташ, че това е грешка, свържи се с поддръжката.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Действието ти не можа да бъде извършено, защото беше отбелязано от системите ни за безопасност. Ако смяташ, че това е грешка, свържи се с администраторите на тази инстанция.';

  @override
  String get channelDeletedToast => 'Каналът е изтрит';

  @override
  String get categoryDeletedToast => 'Категорията е изтрита';

  @override
  String get channelDeleteNoPermissionTitle => 'Не можеш да изтриеш това';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Нямаш разрешение да изтриеш този канал.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Нямаш разрешение да изтриеш тази категория.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Вече не съществува';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Този канал вече не съществува. Може вече да е бил изтрит.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Тази категория вече не съществува. Може вече да е била изтрита.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Каналът не можа да бъде изтрит';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Неуспешно изтриване на тази категория';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Неуспешно актуализиране на разрешенията за канала';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Настройките на канала не можаха да бъдат запазени';

  @override
  String get emojiSlotsFullTitle => 'Няма свободни слотове за емоджита';

  @override
  String get stickerSlotsFullTitle => 'Няма свободни слотове за стикери';

  @override
  String get emojiSomeFailedMessage =>
      'Прегледай тези файлове и опитай отново с по-малки или по-прости изображения.';

  @override
  String get emojiNameInvalidCharacters =>
      'Имената на емоджитата могат да съдържат само букви, цифри и долни черти.';

  @override
  String get emojiErrorGoneTitle => 'Това емоджи вече не съществува';

  @override
  String get emojiRenameGoneMessage =>
      'Възможно е да е било изтрито. Името беше върнато към предишното.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Не можеш да преименуваш това емоджи';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Нямаш разрешение да преименуваш това емоджи. Името беше върнато към предишното.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Изчакай малко и опитай да преименуваш отново.';

  @override
  String get emojiRenameFailedMessage =>
      'Името беше върнато към предишното. Опитай отново след малко.';

  @override
  String get emojiDeleteGoneMessage => 'Изглежда, че вече е изтрито.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Не можеш да изтриеш това емоджи';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Нямаш разрешение да изтриеш това емоджи.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Изчакай малко и опитай да изтриеш отново.';

  @override
  String get stickerTooLargeTitle => 'Стикерът е твърде голям';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Услугата за качване отхвърли този стикер, тъй като е по-голям от $maxSize. Опитай с по-малък файл, по-опростено изображение или по-кратка анимация.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Нещо се обърка при подготовката на този стикер. Опитай друг файл или опитай отново след малко.';

  @override
  String get stickerUpdateFailedTitle =>
      'Стикерът не можа да бъде актуализиран';

  @override
  String get moderationTimeoutFailed =>
      'Неуспешно налагане на време за изчакване на члена. Опитай отново.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Неуспешно премахване на времето за изчакване. Опитай отново.';

  @override
  String get moderationKickFailed =>
      'Неуспешно изгонване на члена. Опитай отново.';

  @override
  String get moderationBanFailed =>
      'Неуспешно забраняване на достъпа на члена. Опитай отново.';

  @override
  String get transferOwnershipFailedTitle =>
      'Неуспешно прехвърляне на собствеността';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'В момента собствеността не може да бъде прехвърлена на $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Неуспешно отменяне на забраната';

  @override
  String get voiceModerationNoPermissionTitle => 'Не можеш да направиш това';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Нямаш разрешение да извършиш това действие с този член.';

  @override
  String get voiceModerationLeftTitle => 'Участникът напусна разговора';

  @override
  String get voiceModerationLeftMessage =>
      'Този член вече не е свързан с гласов канал.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Членът не е намерен';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Този член вече не е в общността. Обнови и опитай отново.';

  @override
  String get voiceJoinTimedOut =>
      'Не можеш да се присъединиш, докато си с наложено време за изчакване.';

  @override
  String get voiceJoinClaimAccount =>
      'Заяви акаунта си, за да се присъединиш към този гласов канал.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Заяви акаунта си, за да започваш или да се присъединяваш към разговори 1:1.';

  @override
  String get voiceJoinUserLimit =>
      'Този гласов канал е достигнал лимита си за потребители. Опитай отново по-късно или се присъедини към друг канал.';

  @override
  String get voiceJoinConnectionLimit =>
      'Достигна лимита за връзки в този гласов канал.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Този гласов канал вече не е наличен.';

  @override
  String get avatarUploadFailedTitle => 'Неуспешно качване на аватара';

  @override
  String get bannerUploadFailedTitle => 'Неуспешно качване на банер';

  @override
  String get animatedImageUseStatic => 'Вместо това качи статично изображение.';

  @override
  String get passkeyDeleteFailedTitle =>
      'Неуспешно изтриване на ключ за достъп';

  @override
  String get premiumPaymentsUnavailableTitle => 'Плащанията не са налични';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Плащанията временно не са налични. Опитай отново след малко.';

  @override
  String get premiumNoSubscriptionTitle => 'Няма активен абонамент';

  @override
  String get premiumNoSubscriptionMessage =>
      'Не успяхме да намерим активен абонамент за този акаунт. Презареди и опитай отново.';

  @override
  String get premiumAlreadyCancelingTitle => 'Анулирането вече е насрочено';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Абонаментът ти вече е настроен да се анулира в края на периода ти на таксуване.';

  @override
  String get premiumNotCancelingTitle =>
      'Абонаментът не е насрочен за анулиране';

  @override
  String get premiumNotCancelingMessage =>
      'Абонаментът ти не е настроен за анулиране, така че няма какво да активираш отново.';

  @override
  String get premiumCancelFailedTitle =>
      'Абонаментът ти не можа да бъде анулиран';

  @override
  String get premiumCancelFailedMessage =>
      'Нещо се обърка при анулирането на абонамента ти. Опитай отново след малко.';

  @override
  String get premiumReactivateFailedTitle =>
      'Абонаментът ти не можа да бъде активиран отново';

  @override
  String get premiumReactivateFailedMessage =>
      'Нещо се обърка при повторното активиране на абонамента ти. Опитай отново след малко.';

  @override
  String get premiumRefundConfirmTitle =>
      'Да възстановим ли сумата за последната ти покупка?';

  @override
  String get premiumRefundConfirmBody =>
      'Това възстановява сумата по последната ти фактура и анулира всички свързани абонаменти. Няма да можеш да поискаш ново самостоятелно възстановяване в следващите 30 дни.';

  @override
  String get premiumRefundConfirm => 'Възстановяване на сума за покупка';

  @override
  String get premiumRefundIssuedToast =>
      'Възстановяването е извършено. Може да отнеме няколко работни дни, докато се появи.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Извън срока за възстановяване на сума';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Последната ти покупка вече не е в срока за възстановяване на сума. Свържи се с поддръжката при проблеми с таксуването.';

  @override
  String get premiumRefundCooldownTitle => 'Наскоро заяви възстановяване';

  @override
  String get premiumRefundCooldownMessage =>
      'Наскоро вече възстанови сума самостоятелно. Можеш да го направиш отново, след като изтече периодът на изчакване.';

  @override
  String get premiumRefundNothingTitle => 'Няма нищо за възстановяване';

  @override
  String get premiumRefundNothingMessage =>
      'Не успяхме да намерим скорошна покупка за възстановяване на сума по този акаунт.';

  @override
  String get premiumRefundFailedTitle =>
      'Неуспешно възстановяване на сумата за тази покупка';

  @override
  String get premiumRefundFailedMessage =>
      'Нещо се обърка при възстановяването на сумата. Свържи се с поддръжката, ако това продължава да се случва.';

  @override
  String get premiumVerifyEmailTitle => 'Първо потвърди имейла си';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Трябва да потвърдиш имейла си, преди да можеш да закупиш $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Плащането е недостъпно';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Плащането е блокирано за този акаунт. Свържи се с $supportEmail, ако имаш нужда от помощ.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Плащането е блокирано за този акаунт.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Няма връзка с $domain. Провери интернет връзката си и опитай отново.';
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
