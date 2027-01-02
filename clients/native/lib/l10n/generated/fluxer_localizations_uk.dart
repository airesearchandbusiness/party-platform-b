// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class FluxerLocalizationsUk extends FluxerLocalizations {
  FluxerLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get reconnectingTitle => 'Щось пішло не так!';

  @override
  String get chatJumpToPresent => 'Перейти до останніх повідомлень';

  @override
  String get chatViewingOlderMessages => 'Ви переглядаєте старіші повідомлення';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Перейти до першого непрочитаного повідомлення';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Позначити як прочитане';

  @override
  String get chatNewMessagesBarMarkRead => 'Позначити прочитаним';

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

    return '$unreadCountString+ нових повідомлень з $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount нових повідомлень',
      many: '$unreadCount нових повідомлень',
      few: '$unreadCount нові повідомлення',
      one: '$unreadCount нове повідомлення',
    );
    return '$_temp0 з $compactTime';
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

    return '$unreadCountString+ нових з $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount нового',
      many: '$unreadCount нових',
      few: '$unreadCount нові',
      one: '$unreadCount нове',
    );
    return '$_temp0 з $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Щось не так з інстансом.\nМає виправитись за секунду!';

  @override
  String get gatewayReconnectingToast => 'Повторне підключення…';

  @override
  String get gatewayReconnectTryAgain => 'Спробувати ще раз';

  @override
  String get gatewayConnectedToast => 'Підключено';

  @override
  String gatewayOfflineToast(String productName) {
    return 'You\'re offline. $productName reconnects when you\'re back online.';
  }

  @override
  String get sessionExpiredToast =>
      'Ваш сеанс завершився. Будь ласка, увійдіть знову.';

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
    return 'Ваш обліковий запис буде видалено $date. Якщо ви увійдете до цієї дати, видалення буде скасовано.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Ваш обліковий запис заплановано до видалення. Якщо ви увійдете до дати видалення, його буде скасовано.';

  @override
  String get accountDeletionImmediateNotice =>
      'Ми видаляємо ваш обліковий запис просто зараз. Якщо до облікового запису прив\'язана адреса електронної пошти, ми надішлемо вам лист, коли все буде готово.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Ми видаляємо ваш обліковий запис просто зараз.';

  @override
  String get accountDisabledNotice =>
      'Ваш обліковий запис вимкнено. Увійдіть знову, коли захочете ним скористатися.';

  @override
  String splashStartupFailed(String error) {
    return 'Не вдалося запустити: $error';
  }

  @override
  String get retry => 'Спробувати знову';

  @override
  String get splashConnectionLost => 'З\'єднання втрачено';

  @override
  String get splashViewOnStatusPage => 'Переглянути на сторінці статусу';

  @override
  String get splashConnectionIssuesPrompt => 'Проблеми зі з\'єднанням?';

  @override
  String get splashStatusPageLink => 'Сторінка статусу';

  @override
  String get splashReadIncident => 'Прочитати про інцидент';

  @override
  String get splashIncidentHistory => 'Історія інцидентів';

  @override
  String get nagbarLearnMore => 'Докладніше';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Заплановано технічне обслуговування на $localizedTime. Очікувана тривалість: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Триває технічне обслуговування. Очікувана тривалість: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Технічне обслуговування завершено.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Привіт, $displayName, зареєструйте свій обліковий запис, щоб не втратити доступ.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Привіт, $displayName! Будь ласка, підтвердьте свою електронну адресу.';
  }

  @override
  String get verificationResendEmail => 'Надіслати лист повторно';

  @override
  String get verificationEmailSent =>
      'Лист із підтвердженням надіслано. Перевірте свою поштову скриньку.';

  @override
  String get verificationEmailRateLimited =>
      'Ви надіслали забагато листів для підтвердження. Зачекайте трохи й спробуйте знову.';

  @override
  String get nagbarOpenSettings => 'Відкрити налаштування';

  @override
  String get systemPermissionSettingsTitle => 'Увімкнути дозвіл';

  @override
  String get systemPermissionSettingsOpenSettings => 'Відкрити налаштування';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName не має доступу до вашого мікрофона. Ви можете ввімкнути його в налаштуваннях конфіденційності вашого пристрою.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName не має доступу до вашої камери. Ви можете ввімкнути його в налаштуваннях конфіденційності вашого пристрою.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName не має доступу до вашої фотогалереї. Ви можете ввімкнути його в налаштуваннях конфіденційності вашого пристрою.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName не має дозволу на надсилання сповіщень. Ви можете ввімкнути його в налаштуваннях пристрою.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Ваша підписка не поновилася, але ви все ще маєте доступ до переваг $productName до $graceDate. Вживіть заходів зараз, або ви втратите всі переваги.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Не вдалося поновити вашу підписку на $productName. Переваги $productName залишаться у вас до $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Ваша підписка на $productName закінчилася. Поновіть її зараз, щоб зберегти свої переваги.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Ваша підписка на $productName закінчилася.';
  }

  @override
  String get nagbarManageSubscription => 'Керувати підпискою';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Ласкаво просимо до $productFullName. Ознайомтеся з перевагами вашого $productName та керуйте своєю підпискою.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Переглянути функції $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'У вашому інвентарі подарунків чекає новий подарунковий код.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'У вас є $count нових промокодів у подарунковому інвентарі.';
  }

  @override
  String get nagbarViewGiftInventory => 'Переглянути інвентар подарунків';

  @override
  String get nagbarVisionaryMfa =>
      'Увімкніть двофакторну автентифікацію для захисту вашого облікового запису Visionary.';

  @override
  String get nagbarEnableMfa => 'Увімкнути двофакторну автентифікацію';

  @override
  String nagbarGuildMembershipCta(String communityName) {
    return 'Приєднуйтеся до спільноти «$communityName», щоб спілкуватися з командою та бути в курсі подій.';
  }

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String nagbarJoinCommunity(String communityName) {
    return 'Приєднатися до $communityName';
  }

  @override
  String get nagbarPushNotification =>
      'Увімкніть сповіщення, щоб не пропускати повідомлення та згадки.';

  @override
  String get nagbarEnableNotifications => 'Увімкнути сповіщення';

  @override
  String get email => 'Електронна пошта';

  @override
  String get emailInvalid =>
      'Будь ласка, введіть дійсну адресу електронної пошти.';

  @override
  String get password => 'Пароль';

  @override
  String get forgotPassword => 'Забули пароль?';

  @override
  String get logIn => 'Увійти';

  @override
  String get logInWithPasskey => 'Увійти за допомогою ключа доступу';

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
          'Входячи, ви погоджуєтеся з <terms>Умовами використання</terms> та <privacy>Політикою конфіденційності</privacy>.',
      'terms':
          'Входячи, ви погоджуєтеся з <terms>Умовами використання</terms>.',
      'other':
          'Входячи, ви погоджуєтеся з <privacy>Політикою конфіденційності</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'Продовжити через $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Увійдіть за допомогою єдиного входу вашої організації.';

  @override
  String get failedToStartSso => 'Не вдалося запустити SSO';

  @override
  String get ssoCancelled => 'Вхід через SSO було скасовано';

  @override
  String preferSso(String provider) {
    return 'Бажаєте використовувати SSO? Продовжити через $provider.';
  }

  @override
  String get needAccountPrompt => 'Потрібен обліковий запис? ';

  @override
  String get register => 'Зареєструватися';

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
  String get orDivider => 'АБО';

  @override
  String get cancel => 'Скасувати';

  @override
  String get ipAuthCheckEmail => 'Перевірте свою електронну пошту';

  @override
  String ipAuthDescription(String email) {
    return 'Ми надіслали посилання для авторизації цього входу на вашу електронну пошту. Будь ласка, відкрийте свою скриньку для $email.';
  }

  @override
  String get ipAuthConnectionLost => 'З\'єднання втрачено';

  @override
  String get ipAuthConnectionLostDescription =>
      'Ми втратили з\'єднання під час очікування авторизації. Будь ласка, спробуйте ще раз.';

  @override
  String get ipAuthLinkExpired => 'Посилання для входу застаріло';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Це посилання для авторизації застаріло. Будь ласка, увійдіть знову.';

  @override
  String get ipAuthResendEmail => 'Надіслати лист повторно';

  @override
  String get ipAuthResent => 'Надіслано повторно';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$secondsс';
  }

  @override
  String get back => 'Назад';

  @override
  String get next => 'Далі';

  @override
  String get create => 'Створити';

  @override
  String get mfaTitle => 'Двофакторна автентифікація';

  @override
  String get mfaChooseMethod => 'Виберіть метод перевірки';

  @override
  String get mfaMethodTotp => 'Програма-автентифікатор';

  @override
  String get mfaMethodWebauthn => 'Ключ безпеки / ключ доступу';

  @override
  String get mfaTotpDescription =>
      'Введіть 6-значний код із програми-автентифікатора або один із ваших резервних кодів.';

  @override
  String get mfaCodeLabel => 'Код';

  @override
  String get mfaTryAnotherMethod => 'Спробувати інший метод';

  @override
  String get mfaPasskeyUnavailable =>
      'Ключі доступу з цього екземпляра не працюють у цьому застосунку, а інших способів перевірки у вашому обліковому записі немає. Натомість увійдіть у вебверсії.';

  @override
  String get mfaUseSecurityKey => 'Спробувати ключ безпеки / ключ доступу';

  @override
  String get mfaUseBackupCode => 'Використати резервний код';

  @override
  String get mfaUseAuthenticatorCode =>
      'Використати код із програми-автентифікатора';

  @override
  String get accountSelectorTitle => 'Виберіть обліковий запис';

  @override
  String get accountSelectorDescription =>
      'Виберіть обліковий запис, щоб продовжити, або додайте інший.';

  @override
  String get accountAdd => 'Додати обліковий запис';

  @override
  String get accountRemoveDescription =>
      'Це видалить збережений сеанс для цього облікового запису.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Вийти з облікового запису $identifier?';
  }

  @override
  String get accountExpired => 'Термін дії закінчився';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Ваш сеанс для $name завершився. Увійдіть знову.';
  }

  @override
  String get accountManageTitle => 'Керувати обліковими записами';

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
      'Не вдалося змінити обліковий запис. Спробуйте ще раз.';

  @override
  String get profileTabMenuSwitchAccounts => 'Змінити обліковий запис';

  @override
  String get statusChangeSheetTitle => 'Установити статус';

  @override
  String get statusOnlineStatusSection => 'Онлайн-статус';

  @override
  String get statusOnline => 'Онлайн';

  @override
  String get statusIdle => 'Неактивний';

  @override
  String get statusDnd => 'Не турбувати';

  @override
  String get statusInvisible => 'Невидимий';

  @override
  String get statusOffline => 'Не в мережі';

  @override
  String get statusUntilIChangeIt => 'Доки я не зміню';

  @override
  String get statusDontClear => 'Не очищати';

  @override
  String get statusFor10Seconds => 'На 10 секунд';

  @override
  String get statusClearAfter10Seconds => '10 секунд';

  @override
  String get statusClearAfter15Minutes => '15 хвилин';

  @override
  String get statusClearAfter30Minutes => '30 хвилин';

  @override
  String get statusClearAfter1Hour => '1 година';

  @override
  String get statusClearAfter3Hours => '3 години';

  @override
  String get statusClearAfter4Hours => '4 години';

  @override
  String get statusClearAfter8Hours => '8 годин';

  @override
  String get statusClearAfter24Hours => '24 години';

  @override
  String get statusClearAfter3Days => '3 дні';

  @override
  String get statusDndDescription =>
      'Ви не отримуватимете сповіщення на комп\'ютері';

  @override
  String get statusInvisibleDescription => 'Для інших ви будете офлайн';

  @override
  String get customStatusSetTitle => 'Встановити власний статус';

  @override
  String get customStatusCurrentHint => 'Власний статус';

  @override
  String get customStatusClear => 'Очистити власний статус';

  @override
  String get customStatusPlaceholder => 'Що відбувається?';

  @override
  String get customStatusChooseEmoji => 'Виберіть емоджі';

  @override
  String get customStatusClearAfter => 'Очистити через';

  @override
  String get customStatusSave => 'Зберегти';

  @override
  String get accountActive => 'Активний обліковий запис';

  @override
  String get signOut => 'Вийти';

  @override
  String get suspendedTemporaryTitle => 'Обліковий запис заблоковано';

  @override
  String get suspendedBannedTitle => 'Акаунт заблоковано';

  @override
  String get suspendedClosedTitle => 'Акаунт закрито';

  @override
  String get suspendedWhatHappened => 'Що сталося';

  @override
  String get suspendedWhy => 'Чому';

  @override
  String get suspendedHowWeDecided => 'Як ми ухвалили рішення';

  @override
  String get suspendedHowToAppeal => 'Як оскаржити рішення';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Коментар нашої команди: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID рішення: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Правило: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Якщо ви вважаєте, що ми помилилися, напишіть на $email і вкажіть своє ім\'я користувача.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Якщо ви вважаєте, що ми помилилися, напишіть на $email не пізніше $deadline. Вкажіть ID рішення та своє ім\'я користувача. Оскарження безкоштовне, і кожне з них розглядає людина.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Якщо ви вважаєте, що ми помилилися, напишіть на $email не пізніше $deadline. Якщо можете, пишіть з адреси електронної пошти вашого облікового запису та вкажіть ID рішення. Оскарження безкоштовне, і кожне з них розглядає людина.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Щоб попросити нас видалити ваш обліковий запис і дані, напишіть на $email з адреси вашого облікового запису.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Щоб попросити нас видалити ваш обліковий запис і дані, напишіть на $email і вкажіть своє ім\'я користувача.';
  }

  @override
  String get suspendedBackToLogin => 'Назад до входу';

  @override
  String get forgotPasswordTitle => 'Забули пароль?';

  @override
  String get forgotPasswordDescription =>
      'Введіть свою електронну адресу, і ми надішлемо вам посилання для скидання пароля.';

  @override
  String get forgotPasswordSubmit => 'Надіслати посилання для скидання';

  @override
  String get forgotPasswordSentTitle => 'Перевірте свою електронну пошту';

  @override
  String get forgotPasswordSentDescription =>
      'Ми надіслали інструкції зі скидання пароля на вашу електронну адресу. Перевірте папку \"Вхідні\" та перейдіть за посиланням, щоб скинути пароль.';

  @override
  String get forgotPasswordBackToLogin => 'Повернутися до входу';

  @override
  String get resetPasswordTitle => 'Встановити новий пароль';

  @override
  String get resetPasswordDescription =>
      'Введіть новий пароль нижче, щоб завершити процес скидання.';

  @override
  String get resetPasswordNewPassword => 'Новий пароль';

  @override
  String get resetPasswordConfirm => 'Підтвердьте новий пароль';

  @override
  String get resetPasswordSubmit => 'Скинути пароль';

  @override
  String get resetPasswordMismatch => 'Паролі не збігаються.';

  @override
  String get recoverAccountTitle => 'Відновіть свій обліковий запис';

  @override
  String get recoverAccountDescription =>
      'Введіть ім\'я користувача та ключ відновлення з вашого комплекту відновлення, а потім виберіть новий пароль.';

  @override
  String get recoverAccountNoKit =>
      'Немає резервного набору? Попросіть адміністратора цього екземпляра надіслати вам посилання для скидання пароля.';

  @override
  String get recoveryKitTitle => 'Ваш комплект відновлення';

  @override
  String get recoveryKitCreatedDescription =>
      'Якщо ви забудете пароль, цей набір буде єдиним способом повернути доступ до свого облікового запису. Зберігайте його в безпечному місці, наприклад, у менеджері паролів або в роздрукованому вигляді.';

  @override
  String get recoveryKitReplacedDescription =>
      'Ваш старий набір для відновлення більше не працює. Зберігайте цей новий у безпечному місці.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Ваш пароль скинуто. Ваш старий комплект для відновлення більше не працює. Зберігайте цей новий десь у безпечному місці.';

  @override
  String get recoveryKitWarning =>
      'Будь-хто, хто матиме цей ключ, зможе скинути ваш пароль. Ніколи не діліться ним.';

  @override
  String get recoveryKitKeyLabel => 'Ключ відновлення';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Відновлювальний набір $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Збережіть цю сторінку в безпечному місці. Якщо ви забудете пароль, ви зможете скористатися нею, щоб відновити доступ до свого облікового запису. Будь-хто, хто матиме цей ключ відновлення, зможе скинути ваш пароль, тому ніколи не діліться ним.';

  @override
  String get recoveryKitInstanceLabel => 'Екземпляр';

  @override
  String get recoveryKitCreatedAtLabel => 'Створено';

  @override
  String get recoveryKitQrCaption =>
      'Скануйте, щоб відкрити сторінку відновлення з уже заповненими даними.';

  @override
  String get recoveryKitStepsTitle => 'Як відновити ваш обліковий запис';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Перейдіть за посиланням $recoverUrl або відскануйте QR-код.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Введіть своє ім\'я користувача та цей ключ відновлення.';

  @override
  String get recoveryKitStepPassword =>
      'Виберіть новий пароль. Ви отримаєте новий набір для відновлення, а цей перестане працювати.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Резервні коди двофакторної автентифікації';

  @override
  String get recoveryKitBackupCodesNote =>
      'Кожен код діє один раз замість вашого автентифікатора.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Не вдалося завантажити резервні коди.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Додати мої резервні коди двофакторної автентифікації до збереженого зображення';

  @override
  String get recoveryKitCopy => 'Копіювати';

  @override
  String get recoveryKitCopied => 'Ключ відновлення скопійовано';

  @override
  String get recoveryKitSaveImage => 'Зберегти зображення';

  @override
  String get recoveryKitSaved => 'Набір для відновлення збережено';

  @override
  String get recoveryKitSavedToPhotos =>
      'Набір для відновлення збережено у фото';

  @override
  String get recoveryKitSaveFailed =>
      'Не вдалося зберегти набір для відновлення. Спробуй ще раз або скопіюй ключ.';

  @override
  String get recoveryKitAcknowledge =>
      'Я надійно зберіг свій набір для відновлення';

  @override
  String get recoveryKitCreateFailed =>
      'Не вдалося створити ваш комплект відновлення. Ви можете створити його пізніше в налаштуваннях облікового запису.';

  @override
  String get recoveryKitSectionTitle => 'Набір для відновлення';

  @override
  String get recoveryKitSectionDescription =>
      'Дозволяє скинути пароль, якщо ви його забудете.';

  @override
  String get recoveryKitNone => 'У вас ще немає комплекту для відновлення';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Створено $time';
  }

  @override
  String get recoveryKitCreate => 'Створити резервний набір';

  @override
  String get recoveryKitCreateNew => 'Створити новий набір';

  @override
  String get recoveryKitReplaceTitle => 'Створити новий комплект відновлення?';

  @override
  String get recoveryKitReplaceDescription =>
      'Ваш поточний комплект перестане працювати, щойно буде створено новий.';

  @override
  String get recoveryKitReminderTitle => 'Зберегти резервний набір';

  @override
  String get recoveryKitReminderBody =>
      'Ваш обліковий запис не має адреси електронної пошти. Якщо ви забудете пароль, відновити доступ можна буде лише за допомогою комплекту для відновлення. Це займе всього хвилину.';

  @override
  String get registerUsernameSignInHint =>
      'Ви входите за допомогою цього імені користувача. Виберіть те, яке запам\'ятаєте.';

  @override
  String get registerUsernameTaken => 'Цей нікнейм вже зайнятий';

  @override
  String get registerUsernameAvailable => 'Цей нікнейм доступний';

  @override
  String get claimAccountUsernameDescription =>
      'Зареєструйте свій обліковий запис, вибравши ім\'я користувача та пароль. Ви будете входити за їх допомогою, тому оберіть ті, які запам\'ятаєте.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Ваш обліковий запис ще не підтверджено. Без імені користувача та пароля ви не зможете входити з інших пристроїв і можете втратити доступ до свого облікового запису. Підтвердьте свій обліковий запис зараз, щоб захистити його.';

  @override
  String get registerTitle => 'Створити обліковий запис';

  @override
  String get registerDisplayName => 'Ім\'я для відображення (необов\'язково)';

  @override
  String get registerDisplayNameHint => 'Як вас називати?';

  @override
  String get registerUsername => 'Ім\'я користувача (необов\'язково)';

  @override
  String get registerUsernameHint =>
      'Залиште порожнім для випадкового імені користувача';

  @override
  String get registerUsernameTagHint =>
      '4-значний тег буде додано автоматично для забезпечення унікальності';

  @override
  String get registerDateOfBirth => 'Дата народження';

  @override
  String get registerDateOfBirthDone => 'Готово';

  @override
  String get registerDateOfBirthNotSet => 'Не встановлено';

  @override
  String get registerMonth => 'Місяць';

  @override
  String get registerDay => 'День';

  @override
  String get registerYear => 'Рік';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Я погоджуюся з <terms>Умовами використання</terms> та <privacy>Політикою конфіденційності</privacy>',
      'terms': 'Я погоджуюся з <terms>Умовами використання</terms>',
      'other': 'Я погоджуюся з <privacy>Політикою конфіденційності</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Я погоджуюся, що на цьому екземплярі немає терпимості до неприйнятного контенту чи користувачів, які поводяться образливо, і що його адміністратори можуть видаляти контент і облікові записи, які порушують ці правила.';

  @override
  String get registerConfirmPassword => 'Підтвердьте пароль';

  @override
  String get registerSubmit => 'Створити обліковий запис';

  @override
  String get registerHaveAccount => 'Вже маєте обліковий запис? ';

  @override
  String get registerPendingApproval =>
      'Ваш запит на обліковий запис очікує схвалення. Ви зможете ввійти після схвалення адміністратором.';

  @override
  String get registerClosed =>
      'Реєстрацію зараз закрито. Щоб створити обліковий запис, скористайтеся реєстраційним посиланням від адміністратора.';

  @override
  String get passkeyNoCredentials =>
      'Ключі доступу для цієї програми не знайдено. Увійдіть за допомогою електронної пошти та пароля.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'На цьому пристрої немає ключа доступу для цього облікового запису. Скористайтеся пристроєм або менеджером паролів, де ви його зберегли.';

  @override
  String get passkeyDeviceNotSupported =>
      'Ключі доступу не підтримуються на цьому пристрої.';

  @override
  String get passkeyDomainNotAssociated =>
      'Ключі доступу не налаштовано для цієї програми. Увійдіть за допомогою електронної пошти та пароля.';

  @override
  String get passkeyTimeout =>
      'Час автентифікації ключа доступу вичерпано. Спробуйте ще раз.';

  @override
  String get passkeyFailed =>
      'Не вдалося автентифікувати за допомогою ключа доступу. Спробуйте ще раз.';

  @override
  String get errorUnableToCreateAccount =>
      'Не вдалося створити обліковий запис. Спробуйте ще раз.';

  @override
  String get errorUnableToSignIn =>
      'Зараз не вдається увійти. Спробуйте ще раз.';

  @override
  String get errorServiceUnavailable =>
      'Цей екземпляр тимчасово недоступний. Спробуйте ще раз за мить.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Неправильна електронна пошта або пароль.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Неправильне ім\'я користувача або пароль.';

  @override
  String get errorUnableToSendResetLink =>
      'Не вдалося надіслати посилання для скидання. Спробуйте ще раз.';

  @override
  String get errorUnableToResetPassword =>
      'Не вдалося скинути пароль. Спробуйте ще раз.';

  @override
  String get embedInviteJoin => 'Приєднатися до спільноти';

  @override
  String get embedInviteGoTo => 'Перейти до спільноти';

  @override
  String embedInviteOnline(String count) {
    return '$count онлайн';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount учасника',
      many: '$formattedCount учасників',
      few: '$formattedCount учасники',
      one: '$formattedCount учасник',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Невідоме запрошення';

  @override
  String get embedInviteUnknownSubtitle =>
      'Спробуйте попросити нове запрошення.';

  @override
  String get embedInviteHiddenTitle => 'Invite hidden';

  @override
  String get embedInviteHiddenSubtitle => 'Streamer mode hides invites.';

  @override
  String get inviteLinkHidden => 'Invite link hidden';

  @override
  String get embedInviteUnavailable => 'Запрошення недоступне';

  @override
  String get embedInviteJoinGroup => 'Приєднатися до групи';

  @override
  String get embedInviteAlreadyJoined => 'Ви вже учасник';

  @override
  String get embedInviteDisabled => 'Запрошення вимкнено';

  @override
  String get embedInvitePaused => 'Запрошення для цієї спільноти призупинено.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName виявив потенційний рейд, тому нові користувачі наразі не можуть приєднатися.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Ця спільнота призупинила запрошення. Можна спробувати пізніше.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName виявив потенційний рейд у цій спільноті. Запрошення призупинено, тому нові користувачі наразі не можуть приєднатися.';
  }

  @override
  String get inviteAcceptTitle => 'Вас запросили приєднатися до спільноти';

  @override
  String get inviteAcceptJoinButton => 'Приєднатися до спільноти';

  @override
  String get inviteAcceptGoToButton => 'Перейти до спільноти';

  @override
  String get inviteAcceptInvitesPaused => 'Запрошення призупинено';

  @override
  String get inviteAcceptNotFoundTitle => 'Запрошення недійсне';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Це запрошення може бути простроченим або недійсним.';

  @override
  String get invalidDeepLinkTitle => 'Посилання не вдалося відкрити';

  @override
  String get invalidDeepLinkDescription =>
      'Це посилання може бути недійсним, доступним лише в Інтернеті, або у вас може не бути доступу. Перевірте посилання та спробуйте ще раз.';

  @override
  String get invalidDeepLinkGoHomeButton => 'На головну';

  @override
  String get inviteAcceptJoinGroupButton => 'Приєднатися до групи';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Вас запросив до групового приватного чату $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'хтось';

  @override
  String get mentionUnknownChannel => 'невідомий-канал';

  @override
  String get channelAccessDeniedTitle => 'Доступ до каналу заборонено';

  @override
  String get channelAccessDeniedDescription =>
      'У вас немає доступу до каналу, куди було надіслано це повідомлення.';

  @override
  String get messageJumpLinkNoAccess => 'Немає доступу';

  @override
  String get okay => 'Гаразд';

  @override
  String get embedThemeTitle => 'Тема, якою поділилися';

  @override
  String get embedThemeWebOnly =>
      'Теми можна імпортувати лише у вебверсії або на комп\'ютері.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return '«Візіонер» (довічно $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count днів $productName',
      one: '$count день $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тижнів $productName',
      one: '$count тиждень $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count місяців $productName',
      one: '$count місяць $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count років $productName',
      one: '$count рік $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Від $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Натисніть, щоб отримати подарунок!';

  @override
  String get embedGiftAlreadyRedeemed => 'Уже активовано';

  @override
  String get embedGiftClaimAccountHelp =>
      'Щоб активувати цей подарунок, зареєструйте свій обліковий запис.';

  @override
  String get embedGiftClaim => 'Отримати подарунок';

  @override
  String get embedGiftClaimAccount =>
      'Зареєструвати обліковий запис для активації';

  @override
  String get embedGiftUnknownTitle => 'Невідомий подарунок';

  @override
  String get embedGiftUnknownSubtitle =>
      'Цей код подарунка недійсний або вже використаний.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Активуйте свою підписку на $productName, отримавши цей подарунок!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Цей подарунок уже отримано.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Цей подарунок не можна отримати в застосунку для iOS. Отримати його можна в застосунку для комп\'ютера.';

  @override
  String get giftAcceptMaybeLater => 'Можливо, пізніше';

  @override
  String get giftRedeemedToast => 'Подарунок активовано!';

  @override
  String get giftRedeemInvalidTitle => 'Недійсний код подарунка';

  @override
  String get giftRedeemInvalidMessage =>
      'Цей код недійсний або вже використаний.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Подарунок уже активовано';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Цей код уже використано.';

  @override
  String get giftRedeemNotFoundTitle => 'Подарунок не знайдено';

  @override
  String get giftRedeemNotFoundMessage => 'Цього коду не існує.';

  @override
  String get giftRedeemFailedTitle => 'Не вдалося активувати подарунок';

  @override
  String get giftRedeemFailedMessage =>
      'Не вдалося активувати цей подарунок. Спробуйте ще раз.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Не вдалося активувати цей подарунок';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Облікові записи Visionary не можуть активувати подарунки Plutonium. Натомість скопіюйте посилання, щоб поділитися ним з другом.';

  @override
  String get giftCopyLink => 'Копіювати посилання на подарунок';

  @override
  String get privacySettings => 'Налаштування приватності';

  @override
  String get privacyDirectMessages => 'Особисті повідомлення';

  @override
  String get privacyDirectMessagesDescription =>
      'Дозволити приватні повідомлення від інших учасників цієї спільноти';

  @override
  String get privacyBotDirectMessages => 'Особисті повідомлення від бота';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Дозволити ботам із цієї спільноти надсилати вам приватні повідомлення';

  @override
  String get privacyMutualDmsDisabled =>
      'Адміністратори спільноти вимкнули отримання приватних повідомлень виключно від спільних учасників цієї спільноти.';

  @override
  String get communityDebug => 'Налагодження спільноти';

  @override
  String get copiedToClipboard => 'Скопійовано в буфер обміну';

  @override
  String get notificationSettings => 'Налаштування сповіщень';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Вимкнути сповіщення для $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Вимкнення сповіщень спільноти запобігає появі індикаторів непрочитаних повідомлень і сповіщень, якщо ви не згадані.';

  @override
  String get notificationCommunitySettings =>
      'Налаштування сповіщень спільноти';

  @override
  String get notificationAllMessages => 'Усі повідомлення';

  @override
  String get notificationOnlyMentions => 'Лише згадки';

  @override
  String get notificationNothing => 'Нічого';

  @override
  String get notificationSuppressEveryone => 'Приховувати @everyone та @here';

  @override
  String get notificationSuppressRoles => 'Приглушити всі згадки ролей';

  @override
  String get notificationMobilePush => 'Мобільні push-сповіщення';

  @override
  String get notificationOverrides => 'Перевизначення сповіщень';

  @override
  String get notificationSelectChannel => 'Виберіть канал або категорію';

  @override
  String get notificationOnlyAtMentions => 'Лише @згадки';

  @override
  String get notificationMuteChannel => 'Вимкнути сповіщення каналу';

  @override
  String get notificationUnmuteChannel => 'Увімкнути сповіщення каналу';

  @override
  String get notificationUseCategoryDefault =>
      'Використовувати типове значення категорії';

  @override
  String get notificationUseCommunityDefault =>
      'Використовувати налаштування спільноти за замовчуванням';

  @override
  String get notificationNoCategory => 'Без категорії';

  @override
  String get dmMarkAsRead => 'Позначити як прочитане';

  @override
  String get dmMuteConversation => 'Вимкнути сповіщення';

  @override
  String get dmUnmuteConversation => 'Увімкнути сповіщення';

  @override
  String get dmPinDm => 'Закріпити приватний чат';

  @override
  String get dmUnpinDm => 'Відкріпити приватний чат';

  @override
  String get dmAlwaysShowInSidebar => 'Завжди показувати в бічній панелі';

  @override
  String get dmRemoveFromAlwaysShown => 'Видалити з «Завжди показувати»';

  @override
  String get dmCloseDm => 'Закрити приватний чат';

  @override
  String get dmCloseDmConfirmTitle => 'Закрити приватний чат';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Ви впевнені, що хочете закрити приватне повідомлення з $username? Ви завжди зможете відкрити його пізніше.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Видалити ваші повідомлення в цій розмові?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Це назавжди видалить усі повідомлення, які ви коли-небудь надсилали в цій розмові. Цю дію не можна скасувати.';

  @override
  String get dmCopyChannelId => 'Копіювати ID каналу';

  @override
  String get dmChannelIdCopied => 'Ідентифікатор каналу скопійовано';

  @override
  String get dmCopyUserId => 'Копіювати ID користувача';

  @override
  String get dmUserIdCopied => 'Ідентифікатор користувача скопійовано';

  @override
  String get dmViewProfile => 'Переглянути профіль';

  @override
  String get dmVoiceCall => 'Почати голосовий дзвінок';

  @override
  String get incomingVoiceCallTitle => 'Вхідний голосовий виклик';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Прийняти';

  @override
  String get incomingVoiceCallDecline => 'Відхилити';

  @override
  String get incomingVoiceCallLabel => 'Вхідний дзвінок';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Ігнорувати';

  @override
  String get directVoiceCallNotEligible =>
      'Цей виклик неможливо розпочати зараз. Спробуйте пізніше.';

  @override
  String get voiceJoinCallFailed =>
      'Не вдалося підключитися до цього виклику. Перевірте з\'єднання та спробуйте ще раз.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Не вдалося приєднатися до цього виклику. Перевірте з\'єднання та спробуйте ще раз.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Не вдалося оновити цей виклик на сервері. Перевірте з\'єднання та спробуйте ще раз.';

  @override
  String get dmAddNote => 'Додати примітку';

  @override
  String get dmEditGroup => 'Редагувати групу';

  @override
  String get dmInviteToCommunity => 'Запросити до спільноти';

  @override
  String get dmBlock => 'Заблокувати';

  @override
  String get dmLeaveGroup => 'Вийти з групи';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Запрошення до спільноти «$communityName» надіслано';
  }

  @override
  String get dmInviteSendFailed =>
      'Не вдалося надіслати запрошення. Спробуйте ще раз.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count учасника',
      many: '$count учасників',
      few: '$count учасники',
      one: '$count учасник',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'На 15 хвилин';

  @override
  String get dmMuteFor30Min => 'На 30 хвилин';

  @override
  String get dmMuteFor1Hour => 'На 1 годину';

  @override
  String get dmMuteFor3Hours => 'На 3 години';

  @override
  String get dmMuteFor4Hours => 'На 4 години';

  @override
  String get dmMuteFor8Hours => 'На 8 годин';

  @override
  String get dmMuteFor24Hours => 'На 24 години';

  @override
  String get dmMuteFor3Days => 'На 3 дні';

  @override
  String get dmMuteForever => 'Доки я не ввімкну знову';

  @override
  String get dmPinGroupDm => 'Закріпити груповий чат';

  @override
  String get dmUnpinGroupDm => 'Відкріпити груповий чат';

  @override
  String get dmUnnamedGroup => 'Група без назви';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Група «$resolvedName»';
  }

  @override
  String get dmFavoriteDm => 'Додати приватний чат до вибраного';

  @override
  String get dmUnfavoriteDm => 'Видалити приватний чат з вибраного';

  @override
  String get dmFavoriteGroupDm => 'Додати груповий чат до вибраного';

  @override
  String get dmUnfavoriteGroupDm => 'Видалити груповий чат з вибраного';

  @override
  String get dmChangeFriendNickname => 'Змінити псевдонім друга';

  @override
  String get dmRemoveFriend => 'Видалити з друзів';

  @override
  String get dmAddFriend => 'Додати в друзі';

  @override
  String get dmAcceptFriendRequest => 'Прийняти запит на додавання в друзі';

  @override
  String get dmIgnoreFriendRequest => 'Ігнорувати запит на додавання в друзі';

  @override
  String get dmFriendRequestSent => 'Запит на додавання в друзі надіслано';

  @override
  String get dmUnblock => 'Розблокувати';

  @override
  String get dmDebugUser => 'Налагодження користувача';

  @override
  String get dmDebugChannel => 'Налагодження каналу';

  @override
  String get dmDebugCategory => 'Налагодити категорію';

  @override
  String get dmPinned => 'Закріплений приватний чат';

  @override
  String get dmUnpinned => 'Відкріплений приватний чат';

  @override
  String get dmMuted => 'Вимкнено звук DM';

  @override
  String get dmUnmuted => 'Увімкнено звук DM';

  @override
  String get dmRemoveFriendConfirmTitle => 'Видалити з друзів';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Ви впевнені, що хочете видалити $username з друзів?';
  }

  @override
  String get dmBlockConfirmTitle => 'Заблокувати користувача';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Ви впевнені, що хочете заблокувати $username? Він не зможе надсилати вам повідомлення або запити на додавання в друзі.';
  }

  @override
  String get dmFriendRequestSentToast => 'Запит на додавання в друзі надіслано';

  @override
  String get dmAddFriends => 'Додати друзів';

  @override
  String get addFriendSheetTitle => 'Додати в друзі';

  @override
  String get addFriendUsernameLabel => 'Ім\'я користувача друга';

  @override
  String get addFriendSendRequest => 'Надіслати запит';

  @override
  String get addFriendNoUserFound => 'Користувача з таким іменем не знайдено.';

  @override
  String get addFriendInvalidUsername =>
      'Введіть дійсне ім\'я користувача (Ім\'я користувача#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Запит на додавання в друзі надіслано';

  @override
  String get addFriendClaimTitle => 'Зареєструйте свій обліковий запис';

  @override
  String get addFriendClaimDescription =>
      'Зареєструйте свій обліковий запис, щоб надсилати запити на додавання в друзі.';

  @override
  String get addFriendVerifyTitle => 'Підтвердьте свою електронну пошту';

  @override
  String get addFriendVerifyDescription =>
      'Щоб надсилати запити на додавання в друзі, потрібно підтвердити свою електронну адресу.';

  @override
  String get addFriendVerifyEmail => 'Підтвердити електронну пошту';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Вхідні запити ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Вихідні запити ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Вхідний запит на додавання в друзі';

  @override
  String get addFriendOutgoingStatus => 'Запит на додавання в друзі надіслано';

  @override
  String get addFriendViewProfile => 'Переглянути профіль';

  @override
  String get addFriendAccept => 'Прийняти';

  @override
  String get addFriendIgnore => 'Ігнорувати';

  @override
  String get addFriendAcceptTitle => 'Прийняти запит на додавання в друзі';

  @override
  String get addFriendIgnoreTitle => 'Ігнорувати запит на додавання в друзі';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Прийняти запит на додавання в друзі від $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Ігнорувати запит на додавання в друзі від $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Скасувати запит';

  @override
  String get addFriendCancelRequestFailed =>
      'Не вдалося скасувати запит на додавання в друзі. Спробуйте ще раз.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Ця людина зараз не приймає запити на додавання в друзі.';

  @override
  String get addFriendUnblockFirst =>
      'Щоб надіслати запит на додавання в друзі, спочатку розблокуйте користувача.';

  @override
  String get addFriendCannotSendToSelf =>
      'Ви не можете надіслати собі запит на додавання в друзі.';

  @override
  String get addFriendAlreadyFriends => 'Ви вже друзі з цим користувачем.';

  @override
  String get addFriendClaimToSend =>
      'Завершіть реєстрацію, щоб надсилати запити на додавання в друзі.';

  @override
  String get addFriendVerifyToSend =>
      'Підтвердьте свою електронну пошту, перш ніж надсилати запити на додавання в друзі.';

  @override
  String get addFriendFriendsListFull =>
      'Ваш або їхній список друзів заповнений. Видаліть когось і спробуйте ще раз.';

  @override
  String get addFriendSendFailedTitle =>
      'Не вдалося надіслати запит на додавання в друзі';

  @override
  String get addFriendSendFailedMessage =>
      'Не вдалося надіслати запит на додавання в друзі. Спробуйте ще раз.';

  @override
  String get userTagBot => 'БОТ';

  @override
  String get userTagSystem => 'Система';

  @override
  String get userTagOp => 'ТС';

  @override
  String get emojiSearchPlaceholder => 'Знайдіть емоджі своєї мрії';

  @override
  String get emojiSearchEmpty => 'Емоджі не знайдено за вашим запитом';

  @override
  String get emojiAutocompleteDefaultLabel => 'Стандартний емоджі';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Це типовий емоджі у $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Цей емоджі з цієї спільноти. Ви можете використовувати його всюди.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Це власний емоджі зі спільноти.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Це власне емоджі зі спільноти. Щоб використовувати це емоджі, попросіть автора надіслати запрошення.';

  @override
  String get emojiInfoFromHeader => 'Цей емоджі з';

  @override
  String get emojiInfoDiscoverableCommunity => 'У розділі «Огляд»';

  @override
  String get emojiInfoPrivateCommunity => 'Приватна спільнота';

  @override
  String get emojiInfoVerifiedCommunity => 'Верифікована спільнота';

  @override
  String get emojiInfoAddToFavorites => 'Додати до вибраного';

  @override
  String get emojiInfoRemoveFromFavorites => 'Видалити з вибраного';

  @override
  String get emojiFrequentlyUsed => 'Часто вживані';

  @override
  String get emojiTabGifs => 'GIF-файли';

  @override
  String get emojiTabMedia => 'Медіа';

  @override
  String get emojiTabStickers => 'Стікери';

  @override
  String get emojiTabEmojis => 'Емоджі';

  @override
  String get gifPickerSearch => 'Пошук GIF';

  @override
  String get gifPickerSearchKlipy => 'Пошук Klipy';

  @override
  String get gifPickerSearchTenor => 'Пошук Tenor';

  @override
  String get gifPickerFavorites => 'Вибране';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Вибраних GIF ще немає';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Додайте GIF до вибраного, щоб побачити його тут.';

  @override
  String get gifPickerTrending => 'Популярні GIF-файли';

  @override
  String get gifPickerNoResultsTitle => 'Немає результатів пошуку';

  @override
  String get gifPickerNoResultsDescription => 'Спробуйте інший пошуковий запит';

  @override
  String get gifPickerLoadFailedTitle => 'Не вдалося завантажити GIF';

  @override
  String get gifPickerLoadFailedBody =>
      'Перевірте з\'єднання та спробуйте ще раз.';

  @override
  String get emojiCategoryPeople => 'Люди';

  @override
  String get emojiCategoryNature => 'Природа';

  @override
  String get emojiCategoryFood => 'Їжа та напої';

  @override
  String get emojiCategoryActivity => 'Активності';

  @override
  String get emojiCategoryTravel => 'Подорожі та місця';

  @override
  String get emojiCategoryObjects => 'Об\'єкти';

  @override
  String get emojiCategorySymbols => 'Символи';

  @override
  String get emojiCategoryFlags => 'Прапори';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Розблокуйте $emojiCount з $communityCount за допомогою Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Більше не показувати';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count власних емоджі',
      one: '$count власний емоджі',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count спільноти',
      one: '$count спільнота',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Знайдіть ідеальний стікер';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Немає доступних стікерів';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Приєднайтеся до спільноти зі стікерами, щоб використовувати їх тут.';

  @override
  String get stickerPickerEmptyHereTitle => 'Немає доступних стікерів';

  @override
  String get stickerPickerEmptyHereBody =>
      'У цій розмові немає доступних стікерів.';

  @override
  String get stickerPickerNoResultsTitle => 'Стікерів не знайдено';

  @override
  String get stickerPickerNoResultsBody => 'Спробуйте інший пошуковий запит.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Отримайте $stickerCount ($communityCount) з Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стікера',
      many: '$count стікерів',
      few: '$count стікери',
      one: '$count стікер',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Попередження про зовнішнє посилання';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Ви покидаєте $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Зовнішні посилання можуть бути небезпечними. Будьте обережні.';

  @override
  String get externalLinkWarningDestinationUrl => 'URL призначення:';

  @override
  String get externalLinksSectionTitle => 'Зовнішні посилання';

  @override
  String get externalLinksSectionDescription =>
      'Налаштуйте обробку попереджень про зовнішні посилання.';

  @override
  String get externalLinkWarningTrustPrefix => 'Завжди довіряти ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — пропустити це попередження наступного разу';

  @override
  String get externalLinkVisitSite => 'Відвідати сайт';

  @override
  String get externalLinkTrustAllLabel => 'Довіряти всім зовнішнім посиланням';

  @override
  String get externalLinkStripTrackingLabel =>
      'Видаляти параметри відстеження з посилань';

  @override
  String get externalLinkStripTrackingDescription =>
      'Автоматично видаляти параметри відстеження (як-от utm_source, fbclid, gclid) з URL-адрес у повідомленнях, які ви надсилаєте. Очищає посилання до того, як воно дійде до інших.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Довіряти всім зовнішнім посиланням?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Це дозволить довіряти всім зовнішнім посиланням і пропускати попередження для кожного домену. Ваші наявні довірені домени буде замінено. Це менш безпечно.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Довіряти всім';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Припинити довіряти всім посиланням?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Знову відображатимуться попередження про зовнішні посилання. Вам потрібно буде додавати довірені домени окремо.';

  @override
  String get externalLinkStopTrustingAllAction => 'Вимкнути довіру до всіх';

  @override
  String get externalLinkTrustedAllDescription =>
      'Усі зовнішні посилання надійні. Попередження не відображатимуться.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'У вас є $count довірений(і) домен(и). Додайте більше, поставивши прапорець під час відвідування зовнішніх посилань.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Коли увімкнено, попередження про зовнішні посилання не відображатимуться. Це менш безпечно.';

  @override
  String get imageFileTooLarge =>
      'Файл зображення занадто великий. Будь ласка, виберіть файл розміром менше 10 МБ.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Анімовані аватари потребують Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Анімовані банери потребують Plutonium';

  @override
  String get animatedAvifNotSupported => 'Анімовані AVIF не підтримуються';

  @override
  String get animatedAvifNotSupportedBody =>
      'Обрізання та обертання анімованих файлів AVIF ще не підтримується. Якщо ви продовжите, файл буде завантажено в його оригінальному вигляді.';

  @override
  String get uploadAsIs => 'Завантажити як є';

  @override
  String get croppingAnimatedNotSupported =>
      'Обрізання анімованих зображень ще не підтримується. Буде використано оригінальне завантаження.';

  @override
  String get cropAvatar => 'Обрізати аватар';

  @override
  String get cropBanner => 'Обрізати банер';

  @override
  String get skip => 'Пропустити';

  @override
  String get crop => 'Обрізати';

  @override
  String get cropTouchHint =>
      'Зведіть пальці, щоб масштабувати, перетягніть, щоб змістити';

  @override
  String get cropMouseHint =>
      'Перетягніть кути, щоб змінити розмір, перетягніть усередині, щоб перемістити';

  @override
  String get changeYourFluxerTag => 'Змінити ім\'я користувача';

  @override
  String get fluxerTagDescriptionBase =>
      'Імена користувачів можуть містити лише літери (a-z, A-Z), цифри (0-9) та символи підкреслення. Імена користувачів не чутливі до регістру.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Імена користувачів можуть містити лише літери (a-z, A-Z), цифри (0-9) та підкреслення. Імена користувачів нечутливі до регістру. Ви можете вибрати будь-який доступний 4-значний тег від #0000 до #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Імена користувачів можуть містити лише літери (a-z, A-Z), цифри (0-9) та підкреслення. Імена користувачів нечутливі до регістру. Ви можете вибрати будь-який доступний 4-значний тег від #0001 до #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Від $min до $max символів';
  }

  @override
  String get validationAllowedChars =>
      'Лише літери (a-z, A-Z), цифри (0-9) та символи підкреслення (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Ім\'я користувача вже зайняте';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Ім\'я користувача $username#$discriminator вже зайнятий. Продовження автоматично перепризначить ваш дискримінатор.';
  }

  @override
  String get customTagIsTemporary => 'Власний тег є тимчасовим';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Ваш власний 4-значний тег доступний лише під час активної підписки Plutonium. Коли ваша підписка закінчиться $date, ваш тег буде замінено випадковим номером після 3-денного пільгового періоду.';
  }

  @override
  String get customTagTemporaryBody =>
      'Ваш власний 4-значний тег доступний лише під час активної підписки Plutonium. Коли ваша підписка закінчиться, ваш тег буде замінено випадковим номером після 3-денного пільгового періоду.';

  @override
  String get iUnderstandContinue => 'Я розумію, продовжувати';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Якщо ви збережете цей Ім\'я користувача, ваш власний 4-значний тег буде замінено випадковим номером після закінчення вашої підписки Plutonium. Якщо ваша підписка не буде поновлена, у вас буде 3-денний пільговий період перед зміною тегу.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Ваш власний 4-значний тег (#$discriminator) активний під час активної підписки Plutonium. Якщо ваша підписка закінчиться або не буде поновлена після 3-денного пільгового періоду, ваш тег буде замінено випадковим номером.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Налаштуйте свій 4-значний тег або збережіть його під час зміни імені користувача';

  @override
  String get fluxerTagUpdated => 'Ім\'я користувача оновлено';

  @override
  String get fluxerTagUpdateFailed =>
      'Не вдалося оновити Ім\'я користувача. Будь ласка, спробуйте ще раз.';

  @override
  String get continueAction => 'Продовжити';

  @override
  String get profileCustomizationTitle => 'Налаштування профілю';

  @override
  String get profileCustomizationDescription =>
      'Редагуйте вигляд свого профілю й одразу переглядайте результат';

  @override
  String get usernameLabel => 'Ім\'я користувача';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Зареєструйте обліковий запис, щоб змінити ім\'я користувача';

  @override
  String get changeFluxerTag => 'Змінити ім\'я користувача';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Налаштуйте свій 4-значний тег (#$discriminator) на свій смак за допомогою Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Змінити ім\'я користувача та 4-значний тег';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Ваш власний тег (#$discriminator) прив\'язаний до вашої підписки Plutonium і буде замінений випадковим тегом, якщо вона закінчиться.';
  }

  @override
  String get displayNameLabel => 'Ім\'я для відображення';

  @override
  String get pronounsLabel => 'Займенники';

  @override
  String get avatarLabel => 'Аватар';

  @override
  String get changeAvatar => 'Змінити аватар';

  @override
  String get removeAvatar => 'Видалити аватар';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Макс. 10 МБ. Рекомендовано: 512×512px';

  @override
  String get bannerLabel => 'Банер';

  @override
  String get changeBanner => 'Змінити банер';

  @override
  String get removeBanner => 'Видалити банер';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Макс. 10 МБ. Мінімум: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Колір акценту';

  @override
  String get accentColorDescription =>
      'Налаштовує колір рамки та банера у вашому профілі';

  @override
  String get aboutMeLabel => 'Про мене';

  @override
  String get aboutMeHelperText =>
      'Можна використовувати посилання, емоджі та Markdown.';

  @override
  String get emojiPickerTitle => 'Емоджі';

  @override
  String get profileBadgesSettingsTitle => 'Значки';

  @override
  String get profileBadgesSettingsDescription =>
      'Виберіть, які значки інші бачать у вашому профілі.';

  @override
  String get profileBadgesSettingsEmpty => 'У вас поки немає значків.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Не вдалося завантажити ваші значки.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Показувати $badgeLabel у вашому профілі';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Показати всі значки';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще +$count значка, показати всі',
      many: 'Ще +$count значків, показати всі',
      few: 'Ще +$count значки, показати всі',
      one: 'Ще +$count значок, показати всі',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Показується, лише коли ваш значок Visionary видимий і не замаскований під підписку.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Приватність значка Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Керуйте тим, як ваш значок Plutonium відображається іншим';

  @override
  String get hidePlutoniumBadgeLabel => 'Повністю приховати значок Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Повністю приховати ваш значок Plutonium від інших користувачів';

  @override
  String get hidePlutoniumPurchaseDate => 'Приховати дату придбання Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Приховати дату придбання Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Приховати дату першого придбання Plutonium зі свого значка';

  @override
  String get maskVisionaryAsSubscription => 'Маскувати Visionary як підписку';

  @override
  String get maskVisionaryDescription =>
      'Натомість показувати Visionary як звичайну підписку';

  @override
  String get hideVisionaryIdBadge => 'Сховати значок Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Приховати значок ID Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Видалити значок Visionary ID';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass з $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Показувати значок у моєму профілі';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Приховати, коли ви отримали $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Приховати, скільки у вас пропусків Operator Pass';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Макс. 10 МБ. Рекомендовано: 512×512px. Анімовані аватари (GIF) потребують Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Налаштуйте свій профіль за допомогою статичного або анімованого зображення банера, щоб він виділявся.';

  @override
  String get getPlutonium => 'Отримати Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium не можна купити в цій версії застосунку.';

  @override
  String get profilePreviewLabel => 'Попередній перегляд';

  @override
  String get profilePreviewMessage => 'Повідомлення';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Учасник $productName з';
  }

  @override
  String get unclaimedAccountTitle => 'Незареєстрований обліковий запис';

  @override
  String get unclaimedAccountDescription =>
      'Ваш обліковий запис ще не підтверджено. Без електронної пошти та пароля ви можете втратити доступ. Підтвердьте свій обліковий запис зараз, щоб захистити його.';

  @override
  String get claimAccount => 'Зареєструвати обліковий запис';

  @override
  String get profileTypeLabel => 'Тип профілю';

  @override
  String get profileTypeGlobal => 'Глобальний профіль';

  @override
  String get profileTypeGuildDescription =>
      'Ви редагуєте свій профіль для спільноти. Цей профіль буде видимий лише в цій спільноті та замінить ваш глобальний профіль.';

  @override
  String get communityNicknameLabel => 'Псевдонім у спільноті';

  @override
  String get perGuildPremiumUpsellText =>
      'Налаштування вашого аватара, банера, акцентного кольору та біографії для окремих спільнот вимагає Plutonium. Прізвиська спільноти та займенники безкоштовні для всіх.';

  @override
  String get avatarModeInherit => 'Використовувати глобальний профіль';

  @override
  String get avatarModeCustom => 'Використати власне зображення';

  @override
  String get avatarModeUnset => 'Не показувати';

  @override
  String get profileSavedToast => 'Профіль оновлено';

  @override
  String get sudoTitle => 'Підтвердьте свою особу';

  @override
  String get sudoDescription => 'Ця дія вимагає підтвердження для продовження.';

  @override
  String get sudoAuthenticatorCode => 'Код автентифікатора';

  @override
  String get sudoMethodPassword => 'Пароль';

  @override
  String get sudoMethodTotp => 'Автентифікатор';

  @override
  String get sudoVerificationFailed =>
      'Перевірка не вдалася. Спробуйте ще раз.';

  @override
  String get sudoWrongPassword => 'Неправильний пароль. Спробуйте ще раз.';

  @override
  String get sudoEmailCodeSend => 'Надіслати код на електронну пошту';

  @override
  String get sudoEmailCodeSent =>
      'Ми надіслали 6-значний код на вашу адресу електронної пошти.';

  @override
  String get sudoEmailCodeLabel => 'Код із листа';

  @override
  String get sudoEmailCodeResend => 'Надіслати новий код';

  @override
  String get sudoSsoReauthHint => 'Увійдіть знову, щоб підтвердити, що це ви.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Увійти знову';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Увійти через $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Ти увійшов в інший обліковий запис. Увійди в обліковий запис, який використовуєш тут.';

  @override
  String get sudoPasskeyUnavailable =>
      'Ключі доступу з цього екземпляра не працюють у цьому застосунку. Скористайтеся програмою-автентифікатором або резервним кодом чи підтвердьте у вебверсії.';

  @override
  String get securityAccountTitle => 'Обліковий запис';

  @override
  String get securityAccountDescription =>
      'Керуйте своєю електронною поштою, паролем та налаштуваннями облікового запису';

  @override
  String get securitySectionTitle => 'Безпека';

  @override
  String get securitySectionDescription =>
      'Захистіть свій обліковий запис за допомогою двофакторної автентифікації та ключів доступу';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Захистіть свій обліковий запис за допомогою двофакторної автентифікації';

  @override
  String get securityLoginEmailSectionTitle => 'Налаштування електронної пошти';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Керуйте адресою електронної пошти, яку ви використовуєте для входу в $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Електронна адреса';

  @override
  String get securityLoginNoEmailSet => 'Електронну адресу не вказано';

  @override
  String get securityLoginChangeEmail => 'Змінити електронну адресу';

  @override
  String get securityLoginAddEmail => 'Додати електронну пошту';

  @override
  String get securityLoginReveal => 'Показати';

  @override
  String get securityLoginHide => 'Сховати';

  @override
  String get securityLoginPasswordSectionTitle => 'Пароль';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Змініть свій пароль, щоб захистити свій обліковий запис';

  @override
  String get securityLoginCurrentPasswordLabel => 'Поточний пароль';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Останній раз змінено: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Останній раз змінено: Ніколи';

  @override
  String get securityLoginNoPasswordSet => 'Пароль не встановлено';

  @override
  String get securityLoginChangePassword => 'Змінити пароль';

  @override
  String get securityLoginSetPassword => 'Встановити пароль';

  @override
  String get passwordChangeTitle => 'Змінити пароль';

  @override
  String get passwordChangeIntroDescription =>
      'Ми надішлемо код підтвердження на вашу електронну адресу, щоб підтвердити вашу особу перед зміною пароля.';

  @override
  String get passwordChangeStart => 'Почати';

  @override
  String get passwordChangeVerifyTitle => 'Підтвердьте свою електронну пошту';

  @override
  String get passwordChangeVerifyDescription =>
      'Введіть код підтвердження, надісланий на вашу електронну адресу.';

  @override
  String get passwordChangeVerificationCode => 'Код підтвердження';

  @override
  String get passwordChangeVerify => 'Підтвердити';

  @override
  String get passwordChangeNewPasswordTitle => 'Встановити новий пароль';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Введіть новий пароль нижче.';

  @override
  String get passwordChangeNewPassword => 'Новий пароль';

  @override
  String get passwordChangeConfirmPassword => 'Підтвердьте новий пароль';

  @override
  String get passwordChangeSubmit => 'Змінити пароль';

  @override
  String get passwordChangeSuccess => 'Пароль змінено';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Паролі не збігаються';

  @override
  String get passwordChangeInvalidCode => 'Недійсний або прострочений код';

  @override
  String get emailChangeTitle => 'Змінити електронну адресу';

  @override
  String get emailChangeIntroDescription =>
      'Ми надішлемо коди для перевірки вашої особистості перед зміною адреси електронної пошти.';

  @override
  String get emailChangeStart => 'Почати';

  @override
  String get emailChangeVerifyOriginalTitle =>
      'Підтвердити поточну електронну пошту';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Введіть код підтвердження, надісланий на вашу поточну електронну адресу.';

  @override
  String get emailChangeNewEmailTitle => 'Введіть нову електронну адресу';

  @override
  String get emailChangeNewEmailDescription =>
      'Введіть нову адресу електронної пошти, яку ви хочете використовувати.';

  @override
  String get emailChangeNewEmailLabel => 'Нова електронна адреса';

  @override
  String get emailChangeNewEmailSubmit => 'Надіслати код підтвердження';

  @override
  String get emailChangeVerifyNewTitle => 'Підтвердити нову електронну пошту';

  @override
  String get emailChangeVerifyNewDescription =>
      'Введіть код підтвердження, надісланий на вашу нову електронну адресу.';

  @override
  String get emailChangeSuccess => 'Електронну пошту змінено';

  @override
  String get emailChangeInvalidCode => 'Недійсний або прострочений код';

  @override
  String get resend => 'Надіслати повторно';

  @override
  String resendCountdown(int seconds) {
    return 'Надіслати повторно ($secondsс)';
  }

  @override
  String get verificationCode => 'Код підтвердження';

  @override
  String get verify => 'Підтвердити';

  @override
  String get enable => 'Увімкнути';

  @override
  String get disable => 'Вимкнути';

  @override
  String get delete => 'Видалити';

  @override
  String get save => 'Зберегти';

  @override
  String get securityTfaSectionTitle => 'Двофакторна автентифікація';

  @override
  String get securityTfaSectionDescription =>
      'Додайте ще один рівень безпеки для свого облікового запису';

  @override
  String get securityTfaAuthenticatorApp => 'Програма автентифікації';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Двофакторну автентифікацію ввімкнено';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Використовуйте застосунок автентифікації для генерації кодів двофакторної автентифікації';

  @override
  String get securityTfaBackupCodes => 'Резервні коди';

  @override
  String get securityTfaBackupCodesDescription =>
      'Переглядайте резервні коди для відновлення облікового запису та керуйте ними';

  @override
  String get securityTfaViewCodes => 'Переглянути коди';

  @override
  String get securityPasskeysSectionTitle => 'Ключі доступу';

  @override
  String get securityPasskeysSectionDescription =>
      'Використовуйте ключі доступу для входу без пароля та двофакторної автентифікації';

  @override
  String get securityPasskeysRegistered => 'Зареєстровані ключі доступу';

  @override
  String get securityPasskeysNone => 'Ключі доступу не зареєстровано';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ключів доступу',
      one: 'ключ доступу',
    );
    return '$_temp0 зареєстровано ($count) (макс. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Додати ключ доступу';

  @override
  String securityPasskeysAdded(String date) {
    return 'Додано: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Останнє використання: $date';
  }

  @override
  String get securityPasskeysRename => 'Перейменувати';

  @override
  String get securityPasskeysDeleteTitle => 'Видалити ключ доступу';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Ви впевнені, що хочете видалити ключ доступу «$name»?';
  }

  @override
  String get securityPasskeyNameTitle => 'Назвати ключ доступу';

  @override
  String get securityPasskeyNameLabel => 'Назва ключа доступу';

  @override
  String get securityPasskeyNameHint =>
      'наприклад, YubiKey, iPhone, робочий комп\'ютер';

  @override
  String get securityClaimTitle => 'Функції безпеки';

  @override
  String get securityClaimDescription =>
      'Зареєструйте свій обліковий запис, щоб отримати доступ до функцій безпеки, таких як двофакторна автентифікація та ключі доступу.';

  @override
  String get securityVerifyEmailRequired =>
      'Ви повинні підтвердити свою електронну адресу, перш ніж зможете налаштувати двофакторну автентифікацію або ключі доступу.';

  @override
  String get totpEnableTitle => 'Налаштування програми автентифікації';

  @override
  String get totpEnableDescription =>
      'Відскануйте QR-код за допомогою програми автентифікації, щоб згенерувати коди для двофакторної автентифікації.';

  @override
  String get totpEnableCodeLabel => 'Код';

  @override
  String get totpEnableCodeHint =>
      'Введіть 6-значний код із програми автентифікації';

  @override
  String get totpEnableSuccess => 'Двофакторну автентифікацію ввімкнено';

  @override
  String get totpDisableTitle => 'Видалити застосунок автентифікації';

  @override
  String get totpDisableDescription =>
      'Введіть 6-значний код із програми автентифікації, щоб вимкнути двофакторну автентифікацію.';

  @override
  String get totpDisableSuccess => 'Двофакторну автентифікацію вимкнено';

  @override
  String get backupCodesTitle => 'Резервні коди';

  @override
  String get backupCodesWarning =>
      'Якщо ви втратите доступ до програми автентифікації та не матимете цих кодів, ваш обліковий запис буде назавжди заблоковано. Завантажте або скопіюйте їх зараз і збережіть у безпечному місці.';

  @override
  String get backupCodesCopy => 'Копіювати';

  @override
  String get backupCodesCopied => 'Резервні коди скопійовано в буфер обміну';

  @override
  String get backupCodesAcknowledge =>
      'Я завантажив або скопіював свої резервні коди та зберіг їх у безпечному місці.';

  @override
  String get backupCodesDone => 'Готово';

  @override
  String get dangerZoneSectionTitle => 'Небезпечна зона';

  @override
  String get dangerZoneSectionDescription => 'Незворотні та руйнівні дії';

  @override
  String get dangerZoneDisableTitle => 'Вимкнути обліковий запис';

  @override
  String get dangerZoneDisableDescription =>
      'Тимчасово деактивувати обліковий запис. Ви зможете відновити його пізніше, увійшовши знову.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Видаліть свій обліковий запис і персональні дані. Ви також можете видалити свої повідомлення.';

  @override
  String get dangerZoneDeleteIntro =>
      'Ваш обліковий запис, профіль і персональні дані буде видалено. Повідомлення, які ви не видалите, залишаться там, де ви їх надіслали, без вашого імені чи профілю.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Також видалити мої повідомлення';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Разом з обліковим записом видаляє всі повідомлення, які ви надіслали в особистих повідомленнях, групових чатах і спільнотах.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Щоб зберегти копію своїх даних, спершу надішліть запит на експорт у розділі $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Видалити через 14 днів';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Ви можете скасувати видалення, увійшовши протягом цих 14 днів.';

  @override
  String get dangerZoneDeleteSchedule => 'Запланувати видалення';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Ваш обліковий запис буде видалено після періоду очікування цього екземпляра. Якщо ви увійдете раніше, видалення буде скасовано.';

  @override
  String get dangerZoneDeleteNow => 'Видалити зараз';

  @override
  String get dangerZoneDeleteNowConfirmTitle =>
      'Видалити обліковий запис зараз?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Ваш обліковий запис буде видалено одразу, і його не можна буде відновити.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Оплату вашої підписки Plutonium здійснює Apple. Видалення облікового запису не скасовує її, тому спершу скасуйте підписку в App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Оплату вашої підписки Plutonium здійснює Google Play. Видалення облікового запису не скасовує її, тому спершу скасуйте підписку в Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Вимкнення вашого облікового запису призведе до виходу з усіх сесій. Ви можете повторно активувати свій обліковий запис будь-коли, увійшовши знову.';

  @override
  String get dangerZoneDeleteTitle => 'Видалити обліковий запис';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Неможливо видалити обліковий запис';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Ви власник цих спільнот. Перш ніж видалити обліковий запис, видаліть кожну з них або передайте її іншому учаснику.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Торкніться спільноти, щоб відкрити її налаштування. Кнопка «Видалити спільноту» внизу. Щоб передати спільноту, відкрийте «Учасники», торкніться учасника, торкніться трьох крапок у його профілі й виберіть «Передати право власності».';

  @override
  String get claimAccountTitle => 'Зареєструйте свій обліковий запис';

  @override
  String get claimAccountDescription =>
      'Зареєструйте свій обліковий запис, додавши електронну пошту та пароль. Перед завершенням ми надішлемо код для підтвердження вашої адреси.';

  @override
  String get claimAccountEmailLabel => 'Електронна пошта';

  @override
  String get claimAccountPasswordLabel => 'Пароль';

  @override
  String get claimAccountSendCode => 'Надіслати код';

  @override
  String get claimAccountVerifyDescription =>
      'Введіть код, який ми надіслали на вашу електронну пошту, щоб підтвердити її. Ваш пароль буде встановлено після підтвердження коду.';

  @override
  String get claimAccountSuccess => 'Обліковий запис успішно зареєстровано';

  @override
  String get genericError => 'Виникла помилка';

  @override
  String get networkErrorMessage =>
      'Виникла помилка. Будь ласка, спробуйте ще раз.';

  @override
  String get invalidCode => 'Неправильний код';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count років тому',
      one: '$count рік тому',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count місяців тому',
      one: '$count місяць тому',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count днів тому',
      one: '$count день тому',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count годин тому',
      one: '$count годину тому',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилин тому',
      one: '$count хвилину тому',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тижнів тому',
      one: '$count тиждень тому',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count хвилини',
      many: 'через $count хвилин',
      few: 'через $count хвилини',
      one: 'через $count хвилину',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'за $count години',
      one: 'за $count годину',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'за $count днів',
      one: 'за $count день',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'за $count тижні',
      one: 'за $count тиждень',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count місяців',
      one: 'через $count місяць',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count роки',
      one: 'через $count рік',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'щойно';

  @override
  String get authorizedAppsTitle => 'Авторизовані застосунки';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Цим програмам надано доступ до вашого облікового запису $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Немає авторизованих застосунків';

  @override
  String get authorizedAppsEmptyDescription =>
      'Ви ще не авторизували жодних застосунків для доступу до вашого облікового запису.';

  @override
  String get authorizedAppsLoadError =>
      'Не вдалося завантажити авторизовані застосунки';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Авторизовано $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Надані дозволи';

  @override
  String get authorizedAppsRevoke => 'Скасувати';

  @override
  String get authorizedAppsRevokeTitle => 'Відкликати доступ програми';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Ви впевнені, що хочете відкликати доступ для $appName? Ця програма більше не матиме доступу до вашого облікового запису.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Доступ до основної інформації вашого профілю (ім\'я користувача, аватар тощо)';

  @override
  String get authorizedAppsScopeEmail => 'Переглянути вашу електронну адресу';

  @override
  String get authorizedAppsScopeGuilds =>
      'Переглянути спільноти, учасником яких ви є';

  @override
  String get authorizedAppsScopeConnections =>
      'Переглянути підключені облікові записи';

  @override
  String get authorizedAppsScopeBot =>
      'Додати бота до спільноти із запитаними дозволами';

  @override
  String get authorizedAppsScopeAdmin =>
      'Доступ до адміністративних кінцевих точок';

  @override
  String get applicationsTitle => 'Застосунки';

  @override
  String get applicationsCreate => 'Створити застосунок';

  @override
  String get applicationsCreateSubmit => 'Створити';

  @override
  String get applicationsCreateClaimTooltip =>
      'Щоб створювати застосунки, зареєструйте свій обліковий запис.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Прочитати документацію ($domain)';
  }

  @override
  String get applicationsLoadError => 'Не вдалося завантажити застосунки';

  @override
  String get applicationsLoadErrorDescription =>
      'Перевірте з\'єднання та спробуйте ще раз.';

  @override
  String get applicationsEmptyTitle => 'Ще немає застосунків';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Створіть свій перший застосунок, щоб почати роботу з $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Створено $date';
  }

  @override
  String get applicationsName => 'Назва застосунку';

  @override
  String get applicationsNameHint => 'Мій застосунок';

  @override
  String get applicationsNameRequired => 'Потрібна назва застосунку';

  @override
  String get applicationsBackToList => 'Назад до списку';

  @override
  String get applicationsDetailLoadError =>
      'Не вдалося завантажити цей застосунок';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Спробуйте ще раз або поверніться до списку застосунків.';

  @override
  String get applicationsId => 'ID застосунку';

  @override
  String get applicationsCopyId => 'Копіювати ID';

  @override
  String get applicationsSecretsTitle => 'Секрети й токени';

  @override
  String get applicationsSecretsDescription =>
      'Зберігайте їх у безпеці. Повторне генерування призведе до порушення наявних інтеграцій.';

  @override
  String get applicationsClientSecret => 'Секрет клієнта';

  @override
  String get applicationsBotToken => 'Токен бота';

  @override
  String get applicationsRegenerate => 'Згенерувати повторно';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Згенерувати секрет клієнта повторно?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Згенерувати токен бота повторно?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Повторна генерація зробить поточний секрет недійсним. Оновіть весь код, що використовує старе значення.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Повторна генерація зробить поточний токен недійсним. Оновіть весь код, що використовує старе значення.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Секрет клієнта оновлено. Оновіть весь код, що використовує старий секрет.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Токен бота оновлено. Оновіть код, який використовує старий токен.';

  @override
  String get applicationsRegenerateFailed =>
      'Не вдалося повторно згенерувати секрет';

  @override
  String get applicationsInfoTitle => 'Інформація про застосунок';

  @override
  String get applicationsInfoDescription =>
      'Основні налаштування та дозволені URI переспрямування.';

  @override
  String get applicationsPublicBot => 'Публічний бот';

  @override
  String get applicationsPublicBotDescription =>
      'Дозволити будь-кому запрошувати цього бота до своїх спільнот.';

  @override
  String get applicationsRequireCodeGrant => 'Вимагати надання коду OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Потрібні URI переспрямування та код авторизації під час запрошення цього бота.';

  @override
  String get applicationsRedirectUris => 'URI переспрямування';

  @override
  String get applicationsAddRedirect => 'Додати переспрямування';

  @override
  String get applicationsDeleteRedirect => 'Видалити URI переспрямування';

  @override
  String get applicationsBotProfileTitle => 'Профіль бота';

  @override
  String get applicationsBotProfileDescription =>
      'Аватар, тег і розширені дані профілю для вашого бота.';

  @override
  String get applicationsBotAvatar => 'Аватар бота';

  @override
  String get applicationsUsernameRequired => 'Ім\'я користувача обов\'язкове';

  @override
  String get applicationsUsernameTooLong =>
      'Ім\'я користувача має містити не більше 32 символів';

  @override
  String get applicationsUsernameInvalid =>
      'Ім\'я користувача може містити лише літери, цифри та символи підкреслення';

  @override
  String get applicationsBotUsername => 'Ім\'я користувача бота';

  @override
  String get applicationsDiscriminator => 'Дискримінатор';

  @override
  String get applicationsBotBio => 'Про бота';

  @override
  String get applicationsBotBioHint =>
      'Корисний бот, який робить дивовижні речі!';

  @override
  String get applicationsNoBotBanner => 'Без банера бота';

  @override
  String get applicationsFriendlyBot => 'Дружній бот';

  @override
  String get applicationsFriendlyBotDescription =>
      'Дозволити користувачам надсилати цьому боту запити на додавання в друзі для ручного схвалення.';

  @override
  String get applicationsManualFriendApproval =>
      'Вимагати ручного схвалення запитів на додавання в друзі';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Запити на додавання в друзі до цього бота потребують ручного схвалення.';

  @override
  String get applicationsOauthBuilderTitle => 'Конструктор URL-адрес OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Створіть URL-адресу авторизації з областями та дозволами.';

  @override
  String get applicationsScopes => 'Області дії';

  @override
  String get applicationsRedirectUri => 'URI переспрямування';

  @override
  String get applicationsSelectRedirectUri => 'Виберіть URI переспрямування';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI переспрямування обов\'язковий, оскільки цей бот вимагає надання коду OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'URI переспрямування потрібен, якщо використовується не лише область дії бота.';

  @override
  String get applicationsBotPermissions => 'Дозволи бота';

  @override
  String get applicationsAuthorizeUrl => 'URL-адреса авторизації';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Виберіть області дії (і URI переспрямування, якщо потрібно)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Копіювати URL-адресу авторизації';

  @override
  String get applicationsCopiedUrl => 'URL скопійовано в буфер обміну';

  @override
  String get applicationsDangerTitle => 'Небезпечна зона';

  @override
  String get applicationsDangerSubtitle =>
      'Цю дію не можна скасувати. Видалення застосунку також призведе до видалення його бота.';

  @override
  String get applicationsDangerHelper =>
      'Після видалення застосунок та його облікові дані будуть назавжди видалені.';

  @override
  String get applicationsDelete => 'Видалити застосунок';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Ви впевнені, що хочете видалити $name? Цю дію не можна скасувати. Усі пов’язані дані, включно з користувачем бота, буде безповоротно видалено.';
  }

  @override
  String get applicationsDeleteFailed => 'Не вдалося видалити застосунок';

  @override
  String get applicationsUpdated => 'Застосунок успішно оновлено';

  @override
  String get applicationsNoChanges => 'Немає змін для збереження';

  @override
  String get applicationsSearchBots => 'Застосунки та боти';

  @override
  String get applicationsSearchBotsDescription =>
      'Створюйте застосунки та ботів для свого облікового запису й керуйте ними';

  @override
  String get applicationsSearchInfoDescription =>
      'Редагувати основні дані застосунку та URI переспрямування';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Змінити аватар, тег, біографію, банер бота та поведінку запитів на додавання в друзі';

  @override
  String get applicationsSearchOauthDescription =>
      'Створіть URL-адресу авторизації з областями дії, переспрямуваннями та дозволами бота';

  @override
  String get applicationsSearchSecretsDescription =>
      'Переглянути та повторно згенерувати секрети клієнта й токени бота';

  @override
  String get applicationsSearchBotsKeyword => 'Боти';

  @override
  String get applicationsSearchDocumentation => 'Документація';

  @override
  String get blockedUsersTitle => 'Заблоковані користувачі';

  @override
  String get blockedUsersDescription =>
      'Заблоковані користувачі не можуть надсилати вам запити на додавання в друзі або писати вам безпосередньо.';

  @override
  String get blockedUsersEmptyTitle => 'Немає заблокованих користувачів';

  @override
  String get blockedUsersEmptyDescription => 'Ви ще нікого не заблокували.';

  @override
  String get blockedUsersLoadError =>
      'Не вдалося завантажити заблокованих користувачів';

  @override
  String get blockedUsersUnblock => 'Розблокувати';

  @override
  String get blockedUsersUnblockTitle => 'Розблокувати користувача';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Ви впевнені, що хочете розблокувати $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Копіювати ім\'я користувача';

  @override
  String get blockedUsersCopyId => 'Копіювати ID користувача';

  @override
  String get userProfileLoadError => 'Не вдалося завантажити профіль';

  @override
  String get userProfileLoading => 'Завантаження профілю';

  @override
  String get userProfileRetry => 'Спробувати ще раз';

  @override
  String get userProfileMessage => 'Повідомлення';

  @override
  String get userProfileVoiceCall => 'Голосовий дзвінок';

  @override
  String get userProfileVideoCall => 'Відеодзвінок';

  @override
  String get userProfileEditProfile => 'Редагувати профіль';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Співробітник $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Спільнота $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Партнер $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Мисливець за помилками $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Підписник $premiumProductFullName з $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return 'Visionary $productName';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return 'Visionary $productName з $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID Visionary #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Спільні друзі ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Спільні спільноти ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Спільні друзі';

  @override
  String get userProfileMutualCommunitiesTitle => 'Спільні спільноти';

  @override
  String get userProfileNoMutualFriends => 'Спільних друзів не знайдено.';

  @override
  String get userProfileNoMutualCommunities => 'Спільних спільнот не знайдено.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Нікнейм: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Відкрити приватний чат';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Ви заблокували $username. Ви не зможете надсилати повідомлення, доки не розблокуєте його.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Розблокувати';

  @override
  String get userProfileOpenDm => 'Відкрити приватний чат';

  @override
  String get userProfileNoteTitle => 'Примітка';

  @override
  String get userProfileNoteVisibility => '(видно лише вам)';

  @override
  String get userProfileNoteSave => 'Зберегти';

  @override
  String get userProfileNoteDelete => 'Видалити';

  @override
  String get userProfileMemberSince => 'Учасник з';

  @override
  String get userProfileAboutMe => 'Про мене';

  @override
  String get userProfileRoles => 'Ролі';

  @override
  String get memberRoleAdd => 'Додати роль';

  @override
  String memberRoleRemove(String roleName) {
    return 'Видалити роль $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Цей користувач не має ролей у цій спільноті.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Ще немає ролей. Додайте ролі в $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Немає доступних ролей';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Наразі в цій спільноті немає ролей для призначення, але ви можете створити нову роль у $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Налаштування спільноти';

  @override
  String get guildSettingsRolesTab => 'Ролі';

  @override
  String get memberRolesConfirmOk => 'Гаразд';

  @override
  String get userProfileLocalTime => 'Місцевий час';

  @override
  String get profileLocalTimeSettingsTitle => 'Місцевий час у профілі';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Встановіть часовий пояс один раз, щоб $productName тримав актуальним ваше зміщення від UTC під час переходу на літній час і назад. Інші користувачі бачать лише ваше зміщення від UTC, а не точний ідентифікатор часового поясу.';
  }

  @override
  String get profileLocalTimeEditButton => 'Змінити місцевий час профілю';

  @override
  String get profileLocalTimeTimezoneLabel => 'Часовий пояс';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Оберіть часовий пояс, який $productName використовує для обчислення вашого зміщення від UTC для відображення місцевого часу у профілі.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Пошук часових поясів';

  @override
  String get profileLocalTimeNotSet => 'Не встановлено';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Інші користувачі бачитимуть лише ваш поточний часовий зсув UTC, коли ви вирішите ділитися локальним часом у своєму профілі. Вони не бачать точну назву вашого часового поясу, наприклад $timezoneIdentifierExample. $productName зберігає цю назву лише для того, щоб зсув автоматично оновлювався під час переходу на літній і зимовий час.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Усі';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Дозволити будь-кому, хто може переглядати ваш повний профіль, бачити ваш місцевий час';

  @override
  String get profileLocalTimePrivacyFriends => 'Друзі';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Дозволити друзям бачити ваш місцевий час у профілі';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Учасники спільноти';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Дозволити учасникам спільнот, у яких ви перебуваєте, бачити ваш місцевий час у профілі';

  @override
  String get userProfileSameTimeAsYou => 'Час збігається з вашим';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'На $duration попереду вас';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'На $duration позаду вас';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours годин',
      one: '$hours година',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвилин',
      one: '$minutes хвилина',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours годин',
      one: '$hours година',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвилин',
      one: '$minutes хвилина',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Копіювати ім\'я користувача';

  @override
  String get userProfileCopyUserId => 'Копіювати ID користувача';

  @override
  String get userProfileViewMainProfile => 'Переглянути основний профіль';

  @override
  String get userProfileViewCommunityProfile => 'Переглянути профіль спільноти';

  @override
  String get userProfileBlockUser => 'Заблокувати користувача';

  @override
  String get userProfileUnblockUser => 'Розблокувати користувача';

  @override
  String get userProfileRemoveFriend => 'Видалити з друзів';

  @override
  String get userProfileBlockConfirmTitle => 'Заблокувати користувача';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Ви впевнені, що хочете заблокувати $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Розблокувати користувача';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Ви впевнені, що хочете розблокувати $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Видалити з друзів';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Ви впевнені, що хочете видалити $username з друзів?';
  }

  @override
  String get userProfileFailedSaveNote => 'Не вдалося зберегти примітку';

  @override
  String get userProfileChangeNickname => 'Змінити псевдонім';

  @override
  String get userProfileKick => 'Вигнати';

  @override
  String get userProfileBan => 'Заблокувати';

  @override
  String get userProfileTimeout => 'Тайм-аут';

  @override
  String get userProfileRemoveTimeout => 'Зняти тайм-аут';

  @override
  String get userProfileTransferOwnership => 'Передати право власності';

  @override
  String get userProfileReportMessage => 'Поскаржитися на повідомлення';

  @override
  String get userProfileReportUserProfile => 'Поскаржитися на профіль';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Вигнати $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Ви впевнені, що хочете вигнати $username? Він/вона зможе приєднатися знову за новим запрошенням.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Зняти тайм-аут?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Зняття тайм-ауту дозволить $username знову надсилати повідомлення, реагувати та приєднуватися до голосових каналів.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Передати власність?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Передати власність цієї спільноти користувачеві $username? Це незворотно, і ви втратите всі права власника.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Заблокувати $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Тривалість блокування';

  @override
  String get userProfileBanCustomSecondsLabel => 'Власна тривалість (секунди)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Будь-яке значення від $min до $max секунд';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Видалити історію повідомлень';

  @override
  String get userProfileBanDeleteNone => 'Не видаляти жодних';

  @override
  String get userProfileBanDelete24h => 'За останні 24 години';

  @override
  String get userProfileBanDelete7d => 'За останні 7 днів';

  @override
  String get userProfileBanReasonLabel => 'Причина (необов\'язково)';

  @override
  String get userProfileBanReasonHint => 'Введіть причину блокування';

  @override
  String get userProfileBanSubmit => 'Заблокувати учасника';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Тайм-аут для $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Тривалість тайм-ауту';

  @override
  String get userProfileTimeoutSubmit => 'Тайм-аут для учасника';

  @override
  String get userProfileNicknameLabel => 'Псевдонім';

  @override
  String get userProfileNicknameHint => 'Введіть псевдонім';

  @override
  String get userProfileNicknameSave => 'Зберегти';

  @override
  String userProfileKickSuccess(String username) {
    return 'Учасника $username вигнано';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Учасника $username заблоковано';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Учаснику $username встановлено тайм-аут';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Тайм-аут для $username знято';
  }

  @override
  String get userProfileNicknameSuccess => 'Псевдонім оновлено';

  @override
  String get userProfileTransferSuccess => 'Право власності передано';

  @override
  String get durationPermanent => 'Назавжди';

  @override
  String get duration60Seconds => '60 секунд';

  @override
  String get duration5Minutes => '5 хвилин';

  @override
  String get duration10Minutes => '10 хвилин';

  @override
  String get duration1Hour => '1 година';

  @override
  String get duration12Hours => '12 годин';

  @override
  String get duration1Day => '1 день';

  @override
  String get duration3Days => '3 дні';

  @override
  String get duration5Days => '5 днів';

  @override
  String get duration1Week => '1 тиждень';

  @override
  String get duration2Weeks => '2 тижні';

  @override
  String get duration1Month => '1 місяць';

  @override
  String get durationCustom => 'Власне…';

  @override
  String typingIndicatorOne(String name) {
    return 'Набирає текст $name...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return 'Набирають текст $name1 та $name2...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return 'Набирають текст $name1, $name2 та $name3...';
  }

  @override
  String get typingIndicatorMultiple => 'Кілька людей друкують...';

  @override
  String get typingIndicatorHandful =>
      'Збирається жменька клавіатурних воїнів...';

  @override
  String get typingIndicatorSymphony =>
      'Розпочалася симфонія клацання клавіш...';

  @override
  String get typingIndicatorFiesta => 'Тут справжня вечірка набору тексту';

  @override
  String get typingIndicatorApocalypse => 'Ого, це апокаліпсис друкування';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Раді, що ви тут, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Вітаємо, $username! Почувайтеся як удома.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Привіт, $username! Раді вас бачити.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Привіт, $username! Приєднуйтесь, коли будете готові.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Привіт, $username, раді вас тут бачити!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Привіт, $username! Сподіваємося, вам тут сподобається.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Привіт, $username, ласкаво просимо!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Раді, що ви приєдналися, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Ласкаво просимо, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Вітаємо, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Вітаємо, $username! Ми раді, що ви з нами.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Вітаємо, $username! Сподіваємося, вам тут сподобається.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Вітаємо, $username! Ваша наступна розмова починається тут.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Вітаємо, $username. Ми раді, що ви з нами.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Раді вас бачити, $username! Ласкаво просимо.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Ви тут, $username! Раді, що ви з нами.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Ви прибули, $username! Почнімо.';
  }

  @override
  String get relativeTimeShortNow => 'зараз';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хв',
      one: '$count хв',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count год',
      one: '$count год',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count д',
      one: '$count д',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count міс',
      one: '$count міс',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count р',
      one: '$count р',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Мої пристрої';

  @override
  String get linkedDevicesDescription =>
      'Перегляньте всі пристрої, які зараз увійшли до вашого облікового запису. Відкличте будь-які сеанси, які ви не впізнаєте.';

  @override
  String get linkedDevicesCurrentDevice => 'Поточний пристрій';

  @override
  String get linkedDevicesOtherDevices => 'Інші пристрої';

  @override
  String get linkedDevicesEnterSelection => 'Увійти в режим вибору';

  @override
  String get linkedDevicesExitSelection => 'Вийти з режиму вибору';

  @override
  String get linkedDevicesSelectAll => 'Виділити все';

  @override
  String get linkedDevicesClearSelection => 'Очистити вибір';

  @override
  String get linkedDevicesRevokeTooltip => 'Відкликати пристрій';

  @override
  String get linkedDevicesSignOutAll => 'Вийти з усіх інших пристроїв';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вийти з $count пристроїв',
      one: 'Вийти з $count пристрою',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вийти з $count пристроїв',
      one: 'Вийти з $count пристрою',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Вийти з усіх інших пристроїв';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Це виведе вибрані пристрої з вашого облікового запису. Вам потрібно буде знову увійти на тих пристроях.',
      one:
          'Це виведе вибраний пристрій з вашого облікового запису. Вам потрібно буде знову увійти на цьому пристрої.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Це виведе вибрані пристрої з вашого облікового запису. Вам потрібно буде знову увійти на тих пристроях.';

  @override
  String get linkedDevicesSignOutConfirm => 'Продовжити';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Вам доведеться знову увійти на всіх пристроях, з яких було виконано вихід';

  @override
  String get linkedDevicesLoadErrorTitle => 'Помилка мережі';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'У нас виникли проблеми з підключенням до просторово-часового континууму. Будь ласка, перевірте з\'єднання та спробуйте ще раз.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пристрої відкликано',
      one: 'Пристрій відкликано',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'Не вдалося вийти. Спробуйте ще раз.';

  @override
  String get linkedDevicesUnknownOs => 'Невідома ОС';

  @override
  String get linkedDevicesUnknownPlatform => 'Невідома платформа';

  @override
  String get linkedDevicesViewDetails => 'Переглянути деталі';

  @override
  String get linkedDevicesDetailsTitle => 'Деталі пристрою';

  @override
  String get linkedDevicesDetailsDevice => 'Пристрій';

  @override
  String get linkedDevicesDetailsClient => 'Клієнт';

  @override
  String get linkedDevicesDetailsLocation => 'Місцезнаходження';

  @override
  String get linkedDevicesDetailsIp => 'IP-адреса';

  @override
  String get linkedDevicesDetailsLastUsed => 'Востаннє використано';

  @override
  String get linkedDevicesCurrentSession => 'Поточна сесія';

  @override
  String get linkedDevicesUnknown => 'Невідомо';

  @override
  String slowmodeLabel(String duration) {
    return '$duration режим сповільнення';
  }

  @override
  String get slowmodeTooltipActive =>
      'Ви перебуваєте в режимі сповільнення. Будь ласка, зачекайте перед надсиланням наступного повідомлення.';

  @override
  String get slowmodeTooltipImmune =>
      'Режим сповільнення увімкнено, але ви захищені від нього.';

  @override
  String get slowmodeStatusEnabled => 'Увімкнено повільний режим';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Повільний режим активний ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Встановлено повільний режим на $durationLabel, але ви маєте імунітет.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Встановлено повільний режим на $durationLabel. Зачекайте, перш ніж надсилати наступне повідомлення.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Для цього каналу встановлено повільний режим на $durationLabel.';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Ви не можете надсилати повідомлення в цьому каналі.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Системні оголошення від команди $productName. Тут не можна відповідати.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Обмін повідомленнями в цій спільноті тимчасово призупинено.';

  @override
  String get channelComposerBarrierTimedOut =>
      'У вас тайм-аут. Обмін повідомленнями, реакції та голосовий зв\'язок призупинено до закінчення тайм-ауту.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Щоб надсилати повідомлення в цій спільноті, потрібно зареєструвати свій обліковий запис.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Щоб надсилати повідомлення в цій спільноті, потрібно підтвердити свою електронну адресу.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Ваш обліковий запис занадто новий, щоб надсилати повідомлення в цій спільноті.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Ви ще недостатньо довго є учасником цієї спільноти, щоб надсилати повідомлення.';

  @override
  String get channelComposerBarrierVerifyEmail =>
      'Підтвердити електронну пошту';

  @override
  String get accountLimitedNotice =>
      'Надсилання повідомлень у вашому обліковому записі на паузі. Загляньте в електронну пошту: щоб продовжити, потрібен лише один швидкий крок.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Моє SMS не дійшло';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Напишіть на $supportEmail, і працівник перевірить ваш обліковий запис. Також можна відповісти на лист, який ми вам надіслали.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Країна, де ви перебуваєте';

  @override
  String get messagingPausedHelpCopyDetails => 'Копіювати дані';

  @override
  String get messagingPausedHelpEmailSupport => 'Написати в підтримку';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID облікового запису: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Ім\'я користувача: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Обліковий запис створено: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Країна: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Ці файли занадто великі, щоб надіслати їх разом';

  @override
  String get chatAttachmentDropToUpload => 'Перетягніть файли для завантаження';

  @override
  String get chatAttachmentDropToSend =>
      'Перетягніть файли, щоб надіслати зараз';

  @override
  String get voiceMessageTitle => 'Голосове повідомлення';

  @override
  String get voiceMessageHoldHint =>
      'Утримуйте, щоб записати. Перетягніть до кошика, щоб видалити, проведіть угору, щоб заблокувати, або відпустіть, щоб надіслати.';

  @override
  String get voiceMessageDiscard => 'Видалити голосове повідомлення';

  @override
  String get voiceMessageSend => 'Надіслати голосове повідомлення';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Не вдається розпочати запис. Дозвольте доступ до мікрофона.';

  @override
  String get voiceMessageMicInUse =>
      'Залиште голосовий виклик, щоб записати голосове повідомлення.';

  @override
  String get voiceMessageRecordingFailed =>
      'Не вдалося записати. Спробуйте ще раз.';

  @override
  String get voiceMessageSendFailed =>
      'Не вдалося надіслати голосове повідомлення. Спробуйте ще раз.';

  @override
  String get voiceMessagePlay => 'Відтворити';

  @override
  String get voiceMessagePause => 'Пауза';

  @override
  String get voiceMessageSeekForward => 'Перемотати вперед';

  @override
  String get voiceMessageSeekBackward => 'Перемотати назад';

  @override
  String get chatAttachmentEditTitle => 'Редагувати вкладення';

  @override
  String get chatAttachmentFilenameLabel => 'Ім\'я файлу';

  @override
  String get chatAttachmentDescriptionLabel => 'Опис';

  @override
  String get chatAttachmentDescriptionHint =>
      'Необов\'язковий альтернативний текст';

  @override
  String get chatAttachmentSpoilerLabel => 'Позначити як спойлер';

  @override
  String get chatAttachmentRemove => 'Видалити вкладення';

  @override
  String get chatAttachmentDownload => 'Завантажити';

  @override
  String get chatAttachmentDownloadedToast => 'Збережено у фото';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Не вдалося завантажити вкладення';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName потрібен доступ до вашої фотогалереї, щоб зберегти це вкладення.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Термін дії вкладення закінчився';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Розгорнути ($count рядків)',
      one: 'Розгорнути ($count рядок)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Згорнути ($count рядка)',
      many: 'Згорнути ($count рядків)',
      few: 'Згорнути ($count рядки)',
      one: 'Згорнути ($count рядок)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Розгорнути ($count рядків)',
      one: 'Розгорнути ($count рядок)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Згорнути ($count рядків)',
      one: 'Згорнути ($count рядок)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... залишилося $count рядків)',
      one: '... (залишився $count рядок)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... залишилося $count рядків)',
      one: '... (залишився $count рядок)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Переглянути весь файл';

  @override
  String get chatTextualPreviewChangeLanguage => 'Змінити мову';

  @override
  String get chatTextualPreviewSearchLanguage => 'Шукати мову…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Підсвічування синтаксису';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Нічого не знайдено';

  @override
  String get chatTextualPreviewMoreOptions => 'Більше опцій';

  @override
  String get chatTextualPreviewWrapText => 'Переносити текст';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Файл завеликий для попереднього перегляду (ліміт $previewLimitKb КБ).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Не вдалося завантажити попередній перегляд.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Звичайний текст';

  @override
  String get chatTextualPreviewCopy => 'Копіювати';

  @override
  String get chatAttachmentSourceGallery => 'Галерея';

  @override
  String get chatAttachmentSourceCamera => 'Камера';

  @override
  String get chatAttachmentSourceBrowse => 'Переглянути файли';

  @override
  String get chatAttachmentSpoiler => 'Спойлер';

  @override
  String get chatMediaSpoilerOverlayLabel => 'СПОЙЛЕР';

  @override
  String get chatMediaSpoilerRevealLabel => 'Показати спойлер';

  @override
  String get matureMediaRevealButton => 'Показати';

  @override
  String get matureMediaRevealLabel => 'Показати чутливі медіафайли';

  @override
  String get matureMediaAppLockedLabel =>
      'Чутливі медіафайли приховано на iPhone та iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Чутливі медіафайли приховано для вашого облікового запису.';

  @override
  String get matureContentTitle => 'Контент для дорослих';

  @override
  String get matureCommunityTitle => 'Спільнота для дорослих';

  @override
  String get matureCategoryTitle => 'Категорія для дорослих';

  @override
  String get matureChannelTitle => 'Канал для дорослих';

  @override
  String get communityContentWarningTitle => 'Попередження про вміст спільноти';

  @override
  String get categoryContentWarningTitle => 'Попередження про вміст категорії';

  @override
  String get channelContentWarningTitle => 'Попередження про вміст каналу';

  @override
  String get defaultContentWarningBody => 'Тут міститься делікатний вміст.';

  @override
  String get matureCommunityBody =>
      'Ця спільнота позначена як така, що містить контент для дорослих, і може містити матеріали, які можуть бути неприйнятними для деяких користувачів.';

  @override
  String get matureCategoryBody =>
      'Ця категорія позначена як така, що містить контент для дорослих, і може містити матеріали, які можуть бути неприйнятними для деяких користувачів.';

  @override
  String get matureChannelBody =>
      'Цей канал позначено як такий, що містить контент для дорослих, і може містити матеріали, які можуть бути неприйнятними для деяких користувачів.';

  @override
  String get matureVoiceChannelBody =>
      'Цей голосовий канал позначено як такий, що містить контент для дорослих, і в ньому можуть бути матеріали, неприйнятні для деяких користувачів.';

  @override
  String get matureLinkChannelBody =>
      'Цей канал за посиланням позначено як такий, що містить контент для дорослих, і може відкривати матеріали, які можуть бути неприйнятними для деяких користувачів.';

  @override
  String get matureCommunityUnavailableBody =>
      'Ця спільнота для дорослих недоступна для вашого облікового запису.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Ця категорія для дорослих недоступна для вашого облікового запису.';

  @override
  String get matureChannelUnavailableBody =>
      'Цей канал для дорослих недоступний для вашого облікового запису.';

  @override
  String get matureContentAppLockedBody =>
      'Контент 18+ вимкнено на iPhone та iPad. Щоб переглядати тут спільноти й канали з позначкою 18+, відкрийте Fluxer у вебверсії або на комп\'ютері, перейдіть до розділу «Приватність» у налаштуваннях і ввімкніть «Дозволити контент 18+ на iPhone та iPad».';

  @override
  String get matureContentRegionLockedBody =>
      'Через закони щодо контенту для дорослих у вашому регіоні такий контент тут недоступний.';

  @override
  String get matureMessageHiddenPreview => 'Повідомлення в каналі 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Fluxer недоступний для цього облікового запису';

  @override
  String get ageRangeUnderMinimumBody =>
      'Віковий діапазон, який повідомляє ваш Apple Account, — до 13 років. Fluxer призначений лише для людей віком від 13 років.';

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
  String get matureContentProceedButton => 'Продовжити';

  @override
  String get matureContentUnderstandButton => 'Я розумію';

  @override
  String get matureContentOpenLinkButton => 'Відкрити посилання';

  @override
  String get sensitiveContentFriendDmLabel =>
      'Особисті повідомлення від друзів';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Особисті повідомлення від інших';

  @override
  String get sensitiveContentGuildLabel => 'Повідомлення в каналах спільноти';

  @override
  String get sensitiveContentFilterShow => 'Показувати';

  @override
  String get sensitiveContentFilterBlur => 'Розмити';

  @override
  String get sensitiveContentFilterBlock => 'Заблокувати';

  @override
  String get sensitiveContentResetButton => 'Скинути';

  @override
  String get sensitiveContentSaveButton => 'Зберегти';

  @override
  String get sensitiveContentAppLockedHint =>
      'Щоб вибрати тут «Показувати», відкрийте Fluxer у вебверсії або на комп\'ютері, перейдіть до розділу «Приватність» у налаштуваннях і ввімкніть «Дозволити контент 18+ на iPhone та iPad».';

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
      other: '$count файлів',
      one: '$count файлу',
    );
    return 'Завантаження $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Термін дії закінчується $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Термін дії з $start до $end';
  }

  @override
  String get connectionsTitle => 'Підключення';

  @override
  String connectionsDescription(String productName) {
    return 'Підключіть зовнішні облікові записи та домени до свого профілю $productName. Перевірені підключення відображатимуться у вашому профілі для інших.';
  }

  @override
  String get connectionsEmptyTitle => 'Ще немає підключень';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Підключіть свій обліковий запис Bluesky або підтвердьте володіння доменом, щоб відобразити їх у своєму профілі.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Підтвердьте володіння доменом, щоб відобразити його у своєму профілі.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Домен';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Додати підключення Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Додати підключення домену';

  @override
  String get connectionEdit => 'Редагувати';

  @override
  String get connectionRemove => 'Видалити';

  @override
  String get connectionVerifiedLabel => 'Це підключення підтверджено.';

  @override
  String get connectionUnverifiedLabel => 'Це підключення не підтверджено.';

  @override
  String get connectionAddTitle => 'Додати підключення';

  @override
  String get connectionTypeLabel => 'Тип підключення';

  @override
  String get connectionHandleLabel => 'Ім\'я користувача';

  @override
  String get connectionDomainLabel => 'Домен';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'У вас уже є це підключення.';

  @override
  String get connectionConnectBluesky => 'Підключитися через Bluesky';

  @override
  String get connectionContinue => 'Продовжити';

  @override
  String get connectionVerifyTitle => 'Підтвердити підключення';

  @override
  String get connectionVerifyInstructions =>
      'Використовуйте запис нижче, щоб підтвердити володіння доменом.';

  @override
  String get connectionDnsRecordTitle => 'Запис DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Хост';

  @override
  String get connectionDnsValueLabel => 'Значення';

  @override
  String get connectionCopyHost => 'Копіювати хост';

  @override
  String get connectionCopyValue => 'Копіювати значення';

  @override
  String get connectionCopied => 'Скопійовано!';

  @override
  String get connectionTokenFileTitle => 'Розмістіть файл токена';

  @override
  String get connectionTokenFileDescription =>
      'Завантажте **fluxer-verification** і помістіть його у папку **.well-known**, щоб ми могли перевірити домен.';

  @override
  String get connectionTokenFileDownload => 'Завантажити fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Файл містить токен верифікації, який ми отримаємо з **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Зберегти fluxer-verification';

  @override
  String get connectionVerifyButton => 'Підтвердити';

  @override
  String get connectionBack => 'Назад';

  @override
  String get connectionEditTitle => 'Редагувати підключення';

  @override
  String get connectionEditDescription =>
      'Виберіть, хто може бачити це підключення у вашому профілі.';

  @override
  String get connectionVisibilityEveryone => 'Усі';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Дозволити всім бачити це підключення у вашому профілі';

  @override
  String get connectionVisibilityFriends => 'Друзі';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Дозволити друзям бачити це підключення';

  @override
  String get connectionVisibilityCommunityMembers => 'Учасники спільноти';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Дозволити учасникам спільнот, у яких ви перебуваєте, бачити це підключення';

  @override
  String get connectionRemoveTitle => 'Видалити підключення';

  @override
  String get connectionRemoveDescription =>
      'Ви впевнені, що хочете видалити це підключення? Цю дію не можна скасувати.';

  @override
  String get connectionRemoveConfirm => 'Видалити';

  @override
  String get connectionsLoadError => 'Не вдалося завантажити підключення';

  @override
  String get connectionsReorderError => 'Не вдалося оновити порядок';

  @override
  String get connectionInitiateFailed =>
      'Не вдалося розпочати перевірку. Спробуйте ще раз.';

  @override
  String get connectionVerifyFailed =>
      'Не вдалося перевірити. Перевірте запис DNS і спробуйте ще раз.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Не вдалося розпочати авторизацію Bluesky.';

  @override
  String get connectionUpdateFailed => 'Не вдалося оновити підключення';

  @override
  String get connectionRemoveFailed => 'Не вдалося видалити підключення';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification збережено';

  @override
  String get connectionTokenSaveFailedToast => 'Не вдалося зберегти файл';

  @override
  String get connectionEnterHandle => 'Введіть дескриптор Bluesky.';

  @override
  String get connectionEnterDomain => 'Введіть домен.';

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
      'Виберіть між системною, темною, вугільною або світлою темою.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Високий динамічний діапазон';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Керуйте відображенням HDR-зображень на моніторах, що підтримують HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Повний динамічний діапазон';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Відображати HDR-зображення з повною яскравістю та діапазоном кольорів.';

  @override
  String get lookAndFeelHdrStandardName => 'Стандартний діапазон';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Перетворювати HDR-зображення у стандартний діапазон, зменшуючи пікову яскравість.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Режим дисплея з високим динамічним діапазоном';

  @override
  String get lookAndFeelThemeDark => 'Темна тема';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Темна (застаріла) тема';

  @override
  String get lookAndFeelThemeCoal => 'Тема «Вугілля»';

  @override
  String get lookAndFeelThemeLight => 'Світла тема';

  @override
  String get lookAndFeelThemeSystem => 'Системна тема';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Синхронізувати тему на всіх пристроях';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Якщо ввімкнено, зміни теми синхронізуватимуться на всіх ваших пристроях. Якщо вимкнено, цей пристрій використовуватиме власні налаштування теми.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Системна тема автоматично вимикає синхронізацію, щоб відстежувати ваші системні налаштування на цьому пристрої.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Не вдалося синхронізувати тему з вашим обліковим записом. Спробуйте ще раз.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Кольори теми';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Налаштуйте окремі кольори теми для цього пристрою.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Редагування: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Синхронізація з Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Використовувати кольори з Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Якщо ввімкнено, зміни кольорів у Theme Studio на комп\'ютері застосовуються на цьому пристрої. Якщо вимкнено, цей пристрій зберігає власні кольори.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Надсилати зміни кольорів до Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Якщо ввімкнено, кольори, які ви змінюєте тут, синхронізуються з Theme Studio на ваших інших пристроях. Якщо вимкнено, Theme Studio на комп\'ютері зберігає власні кольори.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Зміни кольорів у Theme Studio на комп\'ютері не застосовуватимуться на цьому пристрої.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Основні кольори';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Якщо у вас встановлено шпалери чату, цього кольору не буде видно.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Скинути всі кольори для $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle => 'Скинути кольори теми?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Це видалить ваші власні кольори для $mode на цьому пристрої.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Бренд і кнопки';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Чат і повідомлення';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Бічні панелі та навігація';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Текст';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Заголовки';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Статус';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Вбудований вміст і згадки';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Акценти та попередження';

  @override
  String get lookAndFeelThemeColorsGroupControls =>
      'Поверхні та елементи керування';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Масштабування шрифту чату';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Налаштуйте розмір шрифту в області чату.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Розмір шрифту чату';

  @override
  String get lookAndFeelAppZoomTitle => 'Масштаб застосунку';

  @override
  String get lookAndFeelAppZoomDescription => 'Налаштуйте масштаб застосунку.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Шпалери чату';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Виберіть фон для чату. Він залишиться на цьому пристрої.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Ця настройка залишається на цьому пристрої';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Шпалери чату збережено лише на цьому пристрої й не синхронізуються з іншими.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Типово';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Власне зображення';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Зоряне поле';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Колір $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Градієнт $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Зробити шпалери темнішими';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Не вдалося встановити це зображення як шпалери.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Повідомлення';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Виберіть, як відображатимуться повідомлення в каналах чату.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Відстань між групами повідомлень';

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
      'Режим відображення повідомлень';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Зручний';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Просторий макет із чітким візуальним розділенням між повідомленнями.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Щільний';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Максимум повідомлень на екрані з мінімальним інтервалом.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Сховати аватари користувачів';

  @override
  String get lookAndFeelInterfaceTitle => 'Інтерфейс';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Налаштуйте елементи інтерфейсу та поведінку.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Індикатори набору тексту у списку каналів';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Виберіть, як індикатори набору тексту відображатимуться в списку каналів, коли хтось набирає повідомлення.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Індикатор набору тексту + аватари';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Показувати індикатор набору тексту з аватарами користувачів у списку каналів';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Лише індикатор набору тексту';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Показувати лише індикатор набору тексту без аватарів';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Приховано';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Не показувати індикатори набору тексту у списку каналів';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Показувати набір тексту в вибраному каналі';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Якщо вимкнено (за замовчуванням), індикатори набору тексту не відображатимуться в каналі, який ви зараз переглядаєте.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'загальний';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Підказки клавіатури';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Керуйте відображенням підказок комбінацій клавіш у спливаючих підказках.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Приховати підказки клавіатури у спливаючих підказках';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Якщо ввімкнено, ярлики комбінацій клавіш приховуються у спливаючих підказках.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Бічна панель спільноти';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Налаштуйте відображення прямих повідомлень на бічній панелі спільноти.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count спільнот тимчасово недоступні через несправність конденсатора потоку.',
      one:
          '$count спільнота тимчасово недоступна через несправність конденсатора потоку.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Спільнота тимчасово недоступна';

  @override
  String get guildUnavailableDescription =>
      'Щось пішло не так. Ми вже працюємо над цим.';

  @override
  String get guildNotFoundTitle => 'Це не та спільнота, яку ви шукаєте.';

  @override
  String get guildNotFoundDescription =>
      'Спільноту, яку ви шукаєте, можливо, було видалено або у вас немає доступу до неї.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Доступ до спільноти «$communityName» наразі мають лише співробітники $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'тимчасово недоступно';

  @override
  String get lookAndFeelCollapseDMsLabel =>
      'Згорнути прямі повідомлення в папку';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Якщо ввімкнено, непрочитані прямі повідомлення на бічній панелі спільноти згортаються в папку на кнопці $productName. Клацніть кнопку $productName на сторінці прямих повідомлень, щоб розгорнути або згорнути папку.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Відкривати спільноти на останньому каналі';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Якщо торкнутися спільноти, одразу відкриється останній канал, який ви там переглядали. Проведіть праворуч, щоб побачити список її каналів.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Список каналів';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Керуйте поведінкою індикатора непрочитаних повідомлень для каналів із вимкненими сповіщеннями у списках каналів.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Показувати індикатор непрочитаних повідомлень на каналах із вимкненими сповіщеннями';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Якщо ввімкнено, вимкнені канали показують блідий індикатор непрочитаних зліва. Згадки все одно з\'являтимуться незалежно від цього налаштування.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Зараз активні';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Керуйте тим, як \"Зараз активно\" відображається в додатку.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Показувати «Зараз активні» на головному екрані';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Показувати «Зараз активні» на головному екрані, щоб бачити друзів, які спілкуються голосом. Ви побачите попередній перегляд, контекст каналу, хто вже там, і швидкий спосіб приєднатися.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Вибране';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Керуйте видимістю вибраного в усьому додатку.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Увімкнути вибране';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Якщо ввімкнено, ви можете додавати канали до вибраного, і вони з\'являтимуться в розділі \"Вибране\". Якщо вимкнено, усі елементи інтерфейсу, пов\'язані з вибраним (кнопки, пункти меню), будуть приховані. Ваші наявні вибрані будуть збережені.';

  @override
  String get favoritesTitle => 'Вибране';

  @override
  String get favoritesEmptyTitle => 'Вибраного ще немає';

  @override
  String get favoritesEmptyDescription =>
      'Позначайте канали зі списку чатів зірочкою, щоб вони зберігалися тут.';

  @override
  String get favoritesWelcomeTitle => 'Ласкаво просимо до вибраного';

  @override
  String get favoritesWelcomeDescription =>
      'Ваш особистий простір для швидкого доступу до улюблених каналів, особистих повідомлень і груп. Натисніть зірочку на будь-якому каналі, щоб додати його сюди.';

  @override
  String get favoritesWelcomeTip => 'Не для вас? Вимкніть у будь-який час.';

  @override
  String get favoritesDisableButton => 'Вимкнути вибране';

  @override
  String get favoritesAddedToast => 'Додано до вибраного';

  @override
  String get favoritesRemovedToast => 'Видалено з вибраного';

  @override
  String get favoritesHiddenToast => 'Обране приховано';

  @override
  String get favoritesMute => 'Вимкнути сповіщення для вибраного';

  @override
  String get favoritesUnmute => 'Увімкнути сповіщення для вибраного';

  @override
  String get favoritesHeaderMenu => 'Меню обраного';

  @override
  String get favoritesCreateCategory => 'Створити категорію';

  @override
  String get favoritesCategoryNameLabel => 'Назва категорії';

  @override
  String get favoritesHideMutedChannels =>
      'Приховати канали з вимкненими сповіщеннями';

  @override
  String get favoritesShowMutedChannels =>
      'Показати канали з вимкненими сповіщеннями';

  @override
  String get favoritesSetNickname => 'Встановити псевдонім';

  @override
  String get favoritesNicknameLabel => 'Псевдонім';

  @override
  String get favoritesSaveNickname => 'Зберегти псевдонім';

  @override
  String get favoritesMoveToCategory => 'Перемістити до категорії';

  @override
  String get favoritesUncategorized => 'Без категорії';

  @override
  String get favoritesOtherCategory => 'Інше';

  @override
  String get favoritesRemoveFromFavorites => 'Видалити з вибраного';

  @override
  String get favoritesAddToFavorites => 'Додати до вибраного';

  @override
  String get favoritesAddToSavedMedia => 'Додати до збережених медіа';

  @override
  String get favoritesRemoveFromSavedMedia => 'Видалити зі збережених медіа';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Додати до вибраних GIF за URL-адресою';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Видалити з вибраних GIF за URL-адресою';

  @override
  String get savedMediaAddTitle => 'Додати до збережених медіа';

  @override
  String get savedMediaFormNameLabel => 'Назва';

  @override
  String get savedMediaFormNameHint => 'Мої чудові медіа';

  @override
  String get savedMediaFormAltTextLabel => 'Альтернативний текст';

  @override
  String get savedMediaFormAltTextHint => 'Опишіть медіа';

  @override
  String get savedMediaFormTagsLabel => 'Теги';

  @override
  String get savedMediaFormTagsHint => 'смішне, реакція, робота';

  @override
  String get savedMediaSaveError => 'Не вдалося оновити збережені медіа.';

  @override
  String get savedMediaNameRequired => 'Введіть назву.';

  @override
  String get savedMediaEdit => 'Редагувати';

  @override
  String get savedMediaEditTitle => 'Редагувати збережені медіа';

  @override
  String get savedMediaDeleteTitle => 'Видалити збережені медіа';

  @override
  String savedMediaDeleteConfirm(String name) {
    return 'Видалити «$name» зі збережених медіа?';
  }

  @override
  String get savedMediaDeleteFailed => 'Не вдалося видалити збережені медіа.';

  @override
  String get savedMediaSearchHint => 'Пошук збережених медіа';

  @override
  String get savedMediaUnavailableTitle => 'Збережені медіа недоступні';

  @override
  String get savedMediaUnavailableBody => 'Спробуйте ще раз за мить.';

  @override
  String get savedMediaEmptyTitle => 'Немає збережених медіа';

  @override
  String get savedMediaEmptyBody =>
      'Зберігайте медіа з повідомлень, щоб бачити їх тут.';

  @override
  String get savedMediaNoResultsTitle => 'Немає результатів';

  @override
  String get savedMediaNoResultsBody =>
      'Спробуйте інший пошуковий запит або фільтр.';

  @override
  String get savedMediaFilterAll => 'Усі';

  @override
  String get savedMediaFilterImages => 'Зображення';

  @override
  String get savedMediaFilterVideos => 'Відео';

  @override
  String get savedMediaFilterAudio => 'Аудіо';

  @override
  String get savedMediaFilterGifs => 'GIF-файли';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'Як нам зберігати ваші улюблені GIF-файли?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Ви можете зберігати вибрані GIF-файли як вибране лише за URL-адресою або завантажувати їх у збережені медіа. Виберіть варіант, який вам підходить. Ви можете змінити його будь-коли в розділі Налаштування > Додатково > Медіа.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'Улюблені (за замовчуванням): синхронізуються між вашими пристроями, без завантаження, не враховуються в збережених медіа. Оригінальні медіа можуть зникнути, якщо їх видалить хост.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Збережені медіа: завантажені, з можливістю додавання тегів, пошуку та постійного зберігання, але враховуються у ліміті збережених медіа.';

  @override
  String get gifFavoriteFirstTimeHint => 'Ми запитаємо лише один раз.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly =>
      'Використовувати лише URL (рекомендовано)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia =>
      'Використовувати збережені медіа';

  @override
  String get favoritesHideConfirmTitle => 'Сховати вибране';

  @override
  String get favoritesHideConfirmDescription =>
      'Це приховає всі елементи інтерфейсу, пов\'язані з обраним, включно з кнопками та пунктами меню. Ваші наявні обрані будуть збережені, і їх можна буде знову ввімкнути будь-коли в Налаштування > Додатково > Зовнішній вигляд.';

  @override
  String get favoritesDirectMessageSubtitle => 'Особисте повідомлення';

  @override
  String get messagesMediaDisplayGroupTitle => 'Відображення';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Керуйте тим, як відображаються повідомлення, медіафайли та інший вміст.';

  @override
  String get messagesMediaMediaGroupTitle => 'Медіа';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Налаштуйте розмір медіафайлів і кнопки.';

  @override
  String get messagesMediaInputGroupTitle => 'Введення';

  @override
  String get messagesMediaInputGroupDescription =>
      'Налаштуйте параметри введення повідомлень.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Бічна панель';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Налаштуйте відображення бічної панелі спільноти.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Приховувати канали з вимкненими сповіщеннями за замовчуванням';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Автоматично приховувати вимкнені канали на бічній панелі під час приєднання до нових спільнот';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Приховувати канали з вимкненими сповіщеннями за замовчуванням?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'У нових спільнотах, до яких ви приєднаєтеся, канали з вимкненими сповіщеннями автоматично приховуватимуться. Застосувати це налаштування й до всіх наявних спільнот?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Припинити приховувати канали з вимкненими сповіщеннями за замовчуванням?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'У нових спільнотах, до яких ви приєднаєтеся, канали з вимкненими сповіщеннями більше не приховуватимуться автоматично. Показувати такі канали й в усіх наявних спільнотах?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Застосувати до всіх спільнот';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Показувати в усіх спільнотах';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Лише нові спільноти';

  @override
  String get messagesMediaDisplaySectionTitle => 'Відображення медіа';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Керуйте тим, як відображаються зображення, відео та інші медіафайли. Усі медіафайли змінюють розмір і конвертуються. Надзвичайно великі файли, які неможливо стиснути до попереднього перегляду, не будуть вбудовані незалежно від цих налаштувань.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Під час публікації як посилання в чаті';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Під час завантаження безпосередньо в $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle =>
      'Попередній перегляд посилань';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Керуйте тим, як попередньо переглядаються веб-посилання в чаті';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Показувати вбудований вміст і попередній перегляд посилань на сайти';

  @override
  String get messagesMediaReactionsSectionTitle => 'Реакції';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Налаштуйте реакції емоджі на повідомлення';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Показувати реакції емоджі на повідомленнях';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Вміст спойлера';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Керуйте відображенням прихованого вмісту';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Показувати прихований вміст';

  @override
  String get messagesMediaSpoilersOnClickName => 'При натисканні';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Показувати прихований вміст після натискання';

  @override
  String get messagesMediaSpoilersIfModeratorName => 'У каналах, які я модерую';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Завжди показувати прихований вміст у каналах, де у вас є дозвіл «Керувати повідомленнями»';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Завжди';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Завжди показувати прихований вміст';

  @override
  String get messagesMediaSizeSectionTitle => 'Налаштування розміру медіа';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Налаштуйте максимальний розмір для вбудованих та прикріплених медіа. Менші розміри займають менше місця на екрані, тоді як більші показують більше деталей.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Медіа з посилань (вбудовані)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Завантажені вкладення';

  @override
  String get messagesMediaSizeCompactName => 'Компактний (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Менший розмір медіа';

  @override
  String get messagesMediaSizeComfortableName => 'Зручний (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Більший розмір медіа з більшою деталізацією';

  @override
  String get messagesMediaGifsSectionTitle => 'Поведінка GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Керуйте тим, як GIF-файли вставляються в чат';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Автоматично надсилати GIF-файли після вибору';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Завантаження з камери';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Виберіть, чи зберігати фото та відео, зняті за допомогою вбудованої камери, на вашому пристрої';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Зберегти на пристрій';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Автодоповнення виразів (автодоповнення двокрапкою)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Керуйте тим, що з\'являється в автодоповненні виразів під час введення двокрапки. Налаштуйте, які пропозиції показувати, відповідно до ваших уподобань.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Показувати стандартні емоджі в автозаповненні виразів';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Показувати власні емоджі в автозаповненні виразів';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Показувати стікери в автозаповненні виразів';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Показувати збережені медіа в автозаповненні виразів';

  @override
  String get accessibilitySaturationTitle => 'Насиченість';

  @override
  String get accessibilityVisualGroupTitle => 'Візуальні налаштування';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Завжди підкреслювати посилання';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Показувати альтернативний текст на зображеннях';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Відображати альтернативний текст під зображеннями, якщо він доступний.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Приглушити закреслений текст';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Попередній перегляд повідомлень у приватних чатах';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Режим попереднього перегляду повідомлень у приватних чатах';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Усі повідомлення';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Показувати попередній перегляд повідомлень для всіх приватних чатів';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Лише непрочитані приватні чати';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Показувати попередній перегляд повідомлень лише для приватних чатів із непрочитаними повідомленнями';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Немає';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Не показувати попередній перегляд повідомлень у списку приватних чатів';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Програма читання з екрана';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Керуйте роботою $productName зі зчитувачами екрана.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Оголошувати про нові повідомлення';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Дозволити програмам читання з екрана оголошувати нові повідомлення, що надходять у відкритий канал. Звуки сповіщень залишаються без змін.';

  @override
  String get accessibilityTtsGroupTitle => 'Перетворення тексту на мовлення';

  @override
  String get accessibilityTtsGroupDescription =>
      'Оберіть швидкість для озвучення тексту.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Швидкість відтворення мовлення';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Відтворити зразок';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Зразок тиші';

  @override
  String get accessibilityPreviewButtonLabel => 'Кнопка попереднього перегляду';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Так відображаються посилання: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Попередній перегляд користувача';

  @override
  String get accessibilityKeyboardGroupTitle => 'Клавіатура';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Показувати рамку фокусу в полі введення чату';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Клавіша Esc вимикає режим клавіатури';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Показувати комбінації клавіш контекстного меню';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Запитувати підтвердження перед дзвінками';

  @override
  String get accessibilityAnimationGroupTitle => 'Анімація';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Зменшення руху ввімкнено, тому анімації контенту призупинено за замовчуванням. Ви все ще можете ввімкнути будь-яку з них, щоб продовжити відтворення.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Відтворювати анімовані емоджі';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Автоматично відтворювати GIF';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Автоматично відтворювати GIF-файли, коли $productName у фокусі';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Відтворюється попри зменшення руху.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Призупинено через зменшення руху. Увімкніть, щоб анімовані емоджі відтворювалися.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Призупинено через зменшення руху. Увімкніть, щоб GIF-файли відтворювалися.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Анімація стікерів';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Налаштування анімації стікерів';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Завжди анімувати';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Стікери завжди анімуватимуться';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Анімувати під час взаємодії';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Стікери анімуватимуться, коли ви їх натискатимете';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Стікери анімуватимуться, коли ви наводите курсор або взаємодієте з ними';

  @override
  String get accessibilityStickerNeverAnimateName => 'Ніколи не анімувати';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Стікери ніколи не анімуватимуться';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Завжди анімувати, попри зменшений рух.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Зменшення руху обмежує анімацію стікерів лише під час взаємодії. Виберіть «Завжди анімувати», щоб скасувати це обмеження.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'За замовчуванням анімація на мобільних пристроях вмикається під час взаємодії для збереження заряду батареї.';

  @override
  String get accessibilityMotionGroupTitle => 'Рух';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Синхронізувати налаштування зменшення руху із системою';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Використовувати системні налаштування пристрою для зменшення руху або налаштувати нижче.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Зменшити рух';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Вимкнути анімації та переходи. Наразі керується системними налаштуваннями.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Вимкнути анімації та переходи в усьому застосунку.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Анімовані емоджі, GIF-файли та стікери залишаються під вашим контролем на вкладці «Анімація».';

  @override
  String get accessibilityConfirmStartCallTitle => 'Почати дзвінок?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Ви впевнені, що хочете розпочати цей дзвінок?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Почати дзвінок';

  @override
  String get accessibilityTtsSampleDescription =>
      'Прослухайте зразок фрази з обраною швидкістю.';

  @override
  String get accessibilityTtsSampleText =>
      'Док, я з майбутнього. Я прибув сюди на машині часу, яку ви винайшли. Тепер мені потрібна ваша допомога, щоб повернутися в 1985 рік.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Синтез мовлення недоступний на цьому пристрої.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Не вдалося відтворити мовлення. Спробуйте ще раз або перевірте, чи працює виведення звуку.';

  @override
  String get ttsSubstitutionUnknownUser => 'невідомий користувач';

  @override
  String get ttsSubstitutionUnknownRole => 'невідома роль';

  @override
  String get ttsSubstitutionUnknownChannel => 'невідомий канал';

  @override
  String get ttsSubstitutionCodeBlock => 'блок коду';

  @override
  String get ttsSubstitutionSpoiler => 'спойлер';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'емоджі $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'слеш $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName каже: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'У відповідь $replyAuthorName, $authorName каже: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName: $description';
  }

  @override
  String get ttsSentSticker => 'надіслав стікер';

  @override
  String get ttsSentAttachment => 'надіслав вкладення';

  @override
  String ttsSentAttachments(int count) {
    return 'надіслано $count вкладення';
  }

  @override
  String get ttsSentEmbed => 'надіслав вбудований вміст';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author надіслав(ла) $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Надіслано вкладення';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username закріпив(-ла) повідомлення в цьому каналі.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username додав(-ла) $userName до групи.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username додав(-ла) учасника до групи.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username вийшов(-ла) з групи.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username вилучив(-ла) $userName із групи.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username вилучив(-ла) учасника з групи.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username змінив(-ла) назву каналу на «$newName».';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username змінив(-ла) назву каналу.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username змінив(-ла) іконку каналу.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username розпочав(-ла) дзвінок.';
  }

  @override
  String get systemCallJoinTheCall => 'Приєднатися до дзвінка';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username розпочав дзвінок, який тривав $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Ви пропустили дзвінок від $username, який тривав $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Ви пропустили дзвінок від $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'кілька секунд';

  @override
  String get systemCallDurationMinute => 'хвилина';

  @override
  String get systemCallDurationOneYear => '1 рік';

  @override
  String get systemCallDurationOneMonth => '1 місяць';

  @override
  String get systemCallDurationOneWeek => '1 тиждень';

  @override
  String get systemCallDurationOneDay => '1 день';

  @override
  String get systemCallDurationOneHour => '1 година';

  @override
  String systemCallDurationYears(int count) {
    return '$count роки';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count місяців';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count тижнів';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count дні';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count год';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count хвилини';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Оновіть $productName, щоб переглянути це повідомлення.';
  }

  @override
  String get voiceConnectionConfirmTitle =>
      'Підтвердження голосового з\'єднання';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ви вже підключені до цього голосового каналу з $count інших пристроїв. Що ви хочете зробити?',
      one:
          'Ви вже підключені до цього голосового каналу з $count іншого пристрою. Що ви хочете зробити?',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Перейти на цей пристрій';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Просто приєднатися (зберегти інші підключення)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Нічого не робити, я не хочу приєднуватися';

  @override
  String get voiceJoinFailedTitle =>
      'Не вдалося приєднатися до голосового каналу';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Не вдалося від\'єднати інші ваші пристрої. Спробуйте ще раз за мить.';

  @override
  String get voiceChannelJoin => 'Приєднатися до голосового каналу';

  @override
  String get voiceCallJoin => 'Приєднатися до дзвінка';

  @override
  String get voiceChannelJoinConnect => 'Підключитися до голосового чату';

  @override
  String get voiceChannelNoConnectPermission =>
      'У вас немає дозволу приєднатися до цього голосового каналу';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Мікрофон, камера та вміст демонстрації екрана зашифровані наскрізно.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Мікрофон, камера та вміст демонстрації екрана зашифровані наскрізно.';

  @override
  String get voiceChannelE2eeBroken =>
      'Наскрізне шифрування недоступне, оскільки в цьому голосовому каналі є учасник, який його не підтримує.';

  @override
  String get voiceCallE2eeBroken =>
      'Наскрізне шифрування недоступне, оскільки в цьому дзвінку є учасник, який його не підтримує.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Цей клієнт потрібно оновити перед приєднанням до цього зашифрованого дзвінка.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Не вдалося запустити ваш мікрофон. Ви все ще в дзвінку.';

  @override
  String get voiceChannelStatusConnecting => 'Підключення…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Мобільний пристрій';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Комп\'ютер';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Вимкнено спільнотою';

  @override
  String get voiceParticipantTooltipMuted => 'Вимкнено';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Вимкнено спільнотою (звук)';

  @override
  String get voiceParticipantTooltipDeafened => 'Звук вимкнено';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Підключення: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count учасників',
      one: '$count учасник',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Вийти';

  @override
  String get voiceControlMute => 'Вимкнути мікрофон';

  @override
  String get voiceControlUnmute => 'Увімкнути мікрофон';

  @override
  String get voiceControlDeafen => 'Вимкнути звук';

  @override
  String get voiceControlUndeafen => 'Увімкнути звук';

  @override
  String get voiceControlVideo => 'Відео';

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
  String get voiceControlFlipCamera => 'Змінити камеру';

  @override
  String get voiceControlScreenShare => 'Демонстрація екрана';

  @override
  String get voiceScreenShareNotificationText => 'Демонструється ваш екран.';

  @override
  String get voiceControlDisconnect => 'Від\'єднатися';

  @override
  String get voiceInChat => 'У голосовому чаті';

  @override
  String get voiceConnectionFailed => 'Не вдалося підключитися';

  @override
  String get voiceConnectionRetry => 'Спробувати ще раз';

  @override
  String get voiceConnectionDismiss => 'Закрити';

  @override
  String get voiceCallControlsSheetLabel => 'Керування голосовим дзвінком';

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
  String get voiceConnectionDisconnected => 'Від\'єднано';

  @override
  String voicePingMs(int currentLatency) {
    return 'Пінг: $currentLatency мс';
  }

  @override
  String get voiceMeasuringLatency => 'Вимірювання затримки...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Перейти до $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Змінити розмір бічної панелі';

  @override
  String get voiceConnectionTitle => 'Голосове з\'єднання';

  @override
  String get voiceConnectionAdvancedStats => 'Додатково';

  @override
  String get voiceShowCallAvatars => 'Показувати аватари в дзвінку';

  @override
  String get voiceShowConnectionId => 'Показати ідентифікатор підключення';

  @override
  String get voiceAudioProcessing => 'Обробка аудіо';

  @override
  String get voiceConnectionSessionSection => 'Сеанс';

  @override
  String get voiceConnectionDurationLabel => 'Тривалість';

  @override
  String get voiceConnectionParticipantsLabel => 'Учасники';

  @override
  String get voiceConnectionNetworkSection => 'Мережа';

  @override
  String get voiceConnectionPingLabel => 'Пінг';

  @override
  String get voiceConnectionJitterLabel => 'Джитер';

  @override
  String get voiceConnectionSendLabel => 'Надіслати';

  @override
  String get voiceConnectionReceiveLabel => 'Отримано';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes хв $seconds сек';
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
    return '$bandwidth кбіт/с';
  }

  @override
  String get userAreaMuteMicrophone => 'Вимкнути мікрофон';

  @override
  String get userAreaUnmuteMicrophone => 'Увімкнути мікрофон';

  @override
  String get userAreaUserSettings => 'Налаштування користувача';

  @override
  String get voiceParticipantMenuViewProfile => 'Переглянути профіль';

  @override
  String get voiceParticipantMenuReport => 'Поскаржитися';

  @override
  String get voiceParticipantMenuFocus => 'Зосередитися на цій людині';

  @override
  String get voiceParticipantMenuUnfocus => 'Прибрати фокус';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Вимкнути мікрофон у спільноті';

  @override
  String get voiceParticipantMenuCommunityDeafen => 'Вимкнути звук у спільноті';

  @override
  String get voiceParticipantMenuUserVolume => 'Гучність користувача';

  @override
  String get voiceParticipantMenuStreamVolume => 'Гучність трансляції';

  @override
  String get voiceParticipantMenuStopStreaming => 'Припинити трансляцію';

  @override
  String get voiceControlChat => 'Чат';

  @override
  String get voiceCallViewModeLabel => 'Вигляд';

  @override
  String get voiceCallViewModeGrid => 'Сітка';

  @override
  String get voiceCallViewModeFocus => 'Фокус';

  @override
  String get voicePanelSettingsSectionTitle => 'Налаштування голосу';

  @override
  String get voicePanelUseEarpieceLabel => 'Використовувати слухавку';

  @override
  String get voiceOutputRouteSpeaker => 'Динамік';

  @override
  String get voiceOutputRouteEarpiece => 'Слухавка';

  @override
  String get voiceOutputRouteHeadset => 'Навушники';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Змінити аудіовихід';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Показувати лише відео';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Показувати лише учасників із увімкненою камерою.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Показувати мою камеру';

  @override
  String get voicePrioritizeSpeakersLabel => 'Пріоритет для тих, хто говорить';

  @override
  String get voiceTextChatShow => 'Показати чат';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитаними повідомленнями',
      one: '$count непрочитаним повідомленням',
    );
    return 'Показати чат з $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Для відео потрібен дозвіл на використання камери.';

  @override
  String get voiceMicPermissionRequired =>
      'Дозвольте доступ до мікрофона, щоб увімкнути його в цьому дзвінку.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Не вдалося розпочати демонстрацію екрана. Спробуйте ще раз.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Дозвіл на демонстрацію екрана було відхилено.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Демонстрація екрана недоступна на цьому пристрої.';

  @override
  String get voiceWatchStream => 'Дивитися трансляцію';

  @override
  String get voiceStopWatching => 'Зупинити перегляд';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Припинити перегляд поточного потоку';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'На весь екран';

  @override
  String get voiceScreenShareExitFullscreenTooltip =>
      'Вийти з повноекранного режиму';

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
    return 'Масштаб $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Ви транслюєте';

  @override
  String get voiceOwnScreenShareSubtitle => 'Ваш потік активний для учасників.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Відео від заблокованого вами користувача';

  @override
  String get voiceLiveBadge => 'Наживо';

  @override
  String get dmVoiceViewCall => 'Переглянути дзвінок';

  @override
  String get dmVoiceCallFullScreen => 'На весь екран';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Відкрити дзвінок на весь екран';

  @override
  String get dmVoiceStripStatusConnecting => 'Підключення…';

  @override
  String get dmVoiceStripStatusInCall => 'У дзвінку';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Голосовий дзвінок';

  @override
  String get dmVoiceCallBarConnecting => 'Підключення…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Прямий дзвінок';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Груповий дзвінок';

  @override
  String get dmVoiceCallBarIssueFallback => 'Проблема з голосом';

  @override
  String get dmVoiceFullscreenTitle => 'Голосовий';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Голос підключено';

  @override
  String get notificationsPageTitle => 'Сповіщення';

  @override
  String get notificationsFilterUnreads => 'Непрочитані';

  @override
  String get notificationsFilterMentions => 'Згадки';

  @override
  String get notificationsBookmarksTooltip => 'Закладки';

  @override
  String get notificationsMentionFilterTooltip => 'Фільтрувати згадки';

  @override
  String get notificationsMentionFiltersTitle => 'Фільтри згадок';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Включити згадки @everyone та @here';

  @override
  String get notificationsMentionIncludeRoles => 'Включити згадки ролей';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Включити всі згадки спільноти';

  @override
  String get notificationsNoUnreadTitle => 'Немає непрочитаних повідомлень';

  @override
  String get notificationsNoUnreadBody => 'Ви все переглянули.';

  @override
  String get notificationsNoMentionsTitle => 'Немає недавніх згадок';

  @override
  String get notificationsNoMentionsBody =>
      'Усі згадки вас тут з\'являтимуться протягом 7 днів.';

  @override
  String get notificationsMentionsEndTitle => 'Ви досягли кінця';

  @override
  String get notificationsMentionsEndBody =>
      'Ви переглянули всі свої останні згадки. Не хвилюйтеся, незабаром тут з\'являться нові.';

  @override
  String get notificationsJump => 'Перейти';

  @override
  String get notificationsRemoveMentionTooltip => 'Видалити згадку';

  @override
  String get notificationsViewAllUnread => 'Переглянути всі непрочитані';

  @override
  String get notificationsMarkAsRead => 'Позначити як прочитане';

  @override
  String get notificationsExpand => 'Розгорнути';

  @override
  String get notificationsCollapse => 'Згорнути';

  @override
  String get notificationsMessageUnavailable =>
      'Не вдалося завантажити це повідомлення.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author згадав(ла) вас у $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author відповів(ла) вам у $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author згадав(ла) вас:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author відповів(ла) вам:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Надіслати відповідь';

  @override
  String get notificationsRecentActivity => 'Нещодавня активність';

  @override
  String get notificationsRemoveNotification => 'Видалити сповіщення';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining символів залишилося';
  }

  @override
  String get characterCounterTooLong => 'Повідомлення задовге';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Повідомлення може містити не більше ніж $maxLengthString символів. Скоротіть його, щоб надіслати.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining символів залишилося. Отримайте $productName, щоб писати до $premiumMaxLength символів.';
  }

  @override
  String get chatMessageFailedToSend => 'Не вдалося надіслати повідомлення';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Не вдалося надіслати повідомлення. Торкніться, щоб вибрати параметри.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Ваше повідомлення не могло бути доставлено. Зазвичай це відбувається тому, що ви не маєте спільної спільноти з одержувачем або одержувач приймає прямі повідомлення лише від друзів. Можливо, вам також доведеться налаштувати власні параметри конфіденційності прямих повідомлень у розділі $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Ваше повідомлення не вдалося доставити. Щоб надсилати особисті повідомлення, вам потрібно зареєструвати свій обліковий запис.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Ваше повідомлення не вдалося доставити. Щоб надсилати повідомлення, вам потрібно зареєструвати свій обліковий запис.';

  @override
  String get chatSendFailureContentBlocked =>
      'Ваше повідомлення не вдалося доставити, оскільки його позначено нашими системами безпеки. Якщо ви вважаєте, що це помилка, зверніться до служби підтримки.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Ваше повідомлення не вдалося доставити, оскільки його позначено нашими системами безпеки. Якщо ви вважаєте, що це помилка, зверніться до адміністраторів цього екземпляра.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Ваше повідомлення не могло бути доставлено, оскільки воно містить недоречні емоджі або стікери, які не дозволені в цьому контексті.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Це повідомлення бачите тільки ви.';

  @override
  String get chatClientSystemDismiss => 'Закрити';

  @override
  String get privacyDashboardCommunicationSection => 'Спілкування';

  @override
  String get privacyDashboardProfilePrivacySection =>
      'Конфіденційність профілю';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Друзі та особисті повідомлення';

  @override
  String get privacyDashboardActivitySharingSection =>
      'Поширення інформації про активність';

  @override
  String get privacyDashboardSensitiveContentSection => 'Чутливий вміст';

  @override
  String get privacyDashboardDataExportSection => 'Експорт даних';

  @override
  String get privacyDashboardDataDeletionSection => 'Видалення даних';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Хто може бачити ваш повний профіль';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Друзі та всі спільноти';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Ваш повний профіль бачать друзі та всі учасники ваших спільнот';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Лише друзі та невеликі спільноти';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Ваш повний профіль бачать друзі та учасники ваших спільнот, у яких не більше ніж 200 учасників';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Лише друзі';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Ваш повний профіль бачать лише ваші друзі';

  @override
  String get privacyDashboardFriendRequestsTitle =>
      'Запити на додавання в друзі';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Усі';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'Друзі друзів';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Учасники спільноти';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Особисті повідомлення';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Дозволити особисті повідомлення від учасників спільноти';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Дозволити особисті повідомлення від ботів спільноти';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Вхідні дзвінки';

  @override
  String get privacyDashboardAllowedCallers => 'Кому дозволено дзвонити';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Блокувати всі вхідні дзвінки';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Дозволяти дзвонити вам лише друзям (рекомендовано)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Дозволити друзям та додатковим групам, які ви оберете';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Дозволити будь-кому телефонувати вам, навіть незнайомцям';

  @override
  String get privacyDashboardAdditionalGroups => 'Додаткові групи';

  @override
  String get privacyDashboardRingBehavior => 'Поведінка дзвінка';

  @override
  String get privacyDashboardSilentCalls => 'Беззвучні дзвінки від усіх';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Хто може додавати вас у групові чати';

  @override
  String get privacyDashboardAllowedInvites => 'Кому дозволено запрошувати';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Не дозволяйте нікому додавати вас до групових чатів без дозволу';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Дозволити додавати вас без запиту лише друзям (рекомендовано)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Дозволити друзям та додатковим групам додавати вас';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Дозволити будь-кому додавати вас до групових чатів без запиту';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Голосова активність у «Зараз активні»';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Ділитися голосовою активністю з друзями';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Ділитися голосовою активністю з усіма друзями?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Припинити ділитися голосовою активністю з усіма друзями?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Ви збираєтеся почати ділитися своєю голосовою активністю з усіма друзями, включно з майбутніми. Усі вони отримають оновлення, а змінити це можна буде лише через 24 години.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Ви збираєтеся припинити ділитися своєю голосовою активністю з усіма друзями, включно з майбутніми. Усі вони отримають оновлення, а змінити це можна буде лише через 24 години.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Так, поділитися з усіма друзями';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Так, припинити ділитися';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Буде доступно через $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Показ голосової активності оновлено';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Наразі не вдалося оновити спільний доступ до голосової активності';

  @override
  String get privacyDashboardDataExportDesc =>
      'Створіть архів даних свого облікового запису для завантаження, включно з повідомленнями та URL-адресами вкладень. Більшість людей хоче отримати все, але ви можете звузити обсяг нижче.';

  @override
  String get privacyDashboardExportMyData => 'Експортувати мої дані';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Назавжди видалити надіслані вами повідомлення у приватних чатах, групових чатах та спільнотах. Процес виконується у фоновому режимі, і ви отримаєте особисте повідомлення після його завершення.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Видалити мої повідомлення';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Дозволити особисті повідомлення від учасників спільноти?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Блокувати особисті повідомлення від учасників спільноти?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Дозволити ботам надсилати вам особисті повідомлення?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Заборонити ботам надсилати вам особисті повідомлення?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Чи хочете ви також дозволити особисті повідомлення від учасників ваших наявних спільнот?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Чи хочете ви також заблокувати особисті повідомлення від учасників ваших наявних спільнот?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Чи хочете ви також дозволити ботам з наявних спільнот надсилати вам особисті повідомлення?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Ви також бажаєте заблокувати ботів зі своїх наявних спільнот?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Ви також можете змінити цю настройку для кожної спільноти, натиснувши й утримуючи назву спільноти та вибравши \"Налаштування конфіденційності\".';

  @override
  String get privacyDashboardDmConfirmAllowAll => 'Дозволити для всіх спільнот';

  @override
  String get privacyDashboardDmConfirmBlockAll => 'Блокувати в усіх спільнотах';

  @override
  String get privacyDashboardDmConfirmSkip => 'Пропустити цей крок';

  @override
  String get privacyDashboardDataRequestGoBack => 'Назад';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Експортувати мої дані';

  @override
  String get privacyDashboardDataRequestDeleteTitle =>
      'Видалити мої повідомлення';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Ми обробимо це якомога швидше. Ви отримаєте електронний лист, коли ваш архів буде готовий.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Ми обробимо це якомога швидше. Ви отримаєте від нас особисте повідомлення, коли все буде готово.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Що включити';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Усе';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Експортувати всі надіслані вами повідомлення, а також усі налаштування облікового запису, членство та метадані.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Вибірково';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Виберіть типи розмов, спільноти та часовий проміжок, які потрібно включити в архів.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Виберіть, що включити';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Виберіть, які типи розмов потрібно очистити.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Лише місця, до яких я більше не маю доступу';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Видалити повідомлення лише зі спільнот і групових чатів, які ви покинули або з яких вас видалили.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Які розмови';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Увімкніть типи розмов, які ви хочете включити.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Відкриті приватні чати';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Закриті приватні чати';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Групові чати';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Спільноти';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Які спільноти';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Фільтр спільноти';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Включити всі, крім вибраних';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Лише вибрані';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Зараз ви не є учасником жодної спільноти.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Проміжок часу';

  @override
  String get privacyDashboardDataRequestDateMode => 'Проміжок часу';

  @override
  String get privacyDashboardDataRequestAllTime => 'За весь час';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Вибрати діапазон';

  @override
  String get privacyDashboardDataRequestStartDate => 'Дата початку';

  @override
  String get privacyDashboardDataRequestEndDate => 'Дата закінчення';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Залиште поле порожнім, щоб не обмежувати відповідний кінець періоду.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Виберіть принаймні один тип розмов, який потрібно включити.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Дата початку має бути раніше дати завершення.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Перегляньте та підтвердьте';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Ми створимо архів для завантаження з усіма повідомленнями, які ви коли-небудь надсилали, і надішлемо вам електронний лист, коли він буде готовий. Посилання для завантаження в цьому листі дійсне протягом 7 днів.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Ми створимо архів для завантаження, який відповідає наведеним нижче фільтрам, і надішлемо вам електронний лист, коли він буде готовий. Посилання для завантаження в цьому листі дійсне протягом 7 днів.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Назавжди видалити повідомлення, що відповідають фільтрам нижче. Цю дію не можна скасувати.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Після початку відновлення неможливе. Ми надішлемо вам особисте повідомлення, коли процес завершиться.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Запитати експорт';

  @override
  String get privacyDashboardDataRequestDeleteMessages =>
      'Видалити повідомлення';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Область пошуку';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Розмови';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Спільноти';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Проміжок часу';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Немає';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'З $start';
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
      other: '$count спільнот',
      many: '$count спільнот',
      few: '$count спільнот',
      one: '$count спільноти',
    );
    return 'Усі, крім $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count спільноти',
      many: '$count спільнот',
      few: '$count спільноти',
      one: '$count спільнота',
    );
    return 'Лише $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Відкриті приватні чати';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Закриті приватні чати';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Особисті повідомлення (відкриті та закриті)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Групові чати';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Спільноти';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours годин',
      many: '$hours годин',
      few: '$hours години',
      one: '$hours година',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвилин',
      many: '$minutes хвилин',
      few: '$minutes хвилини',
      one: '$minutes хвилина',
    );
    return '$_temp0 і $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours години',
      many: '$hours годин',
      few: '$hours години',
      one: '$hours година',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes хвилини',
      many: '$minutes хвилин',
      few: '$minutes хвилини',
      one: '$minutes хвилина',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунди',
      many: '$seconds секунд',
      few: '$seconds секунди',
      one: '$seconds секунда',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Не вдалося завантажити налаштування конфіденційності';

  @override
  String get privacyDashboardRetry => 'Повторити';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Не вдалося зберегти налаштування конфіденційного вмісту.';

  @override
  String get privacyDashboardDataRequestFailed => 'Не вдалося виконати запит.';

  @override
  String get chatMessageDeleteFailed => 'Не вдалося видалити повідомлення';

  @override
  String get chatMessageAddReaction => 'Додати реакцію';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Двічі торкніться повідомлення, щоб';

  @override
  String get doubleTapEditHint =>
      'Двічі торкніться власного повідомлення, щоб відредагувати його';

  @override
  String get doubleTapReactionEdit => 'Редагувати';

  @override
  String get doubleTapReactionEditTitle => 'Редагувати за замовчуванням';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Виберіть емоджі для подвійного дотику';

  @override
  String get messagesMediaGesturesSectionTitle => 'Жести';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Налаштуйте подвійне торкання та проведення по повідомленнях.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Емоджі реакції';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Використовується, коли подвійне торкання додає реакцію.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Дія подвійного торкання';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'Додати реакцію';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Додає ваше емоджі для подвійного торкання як реакцію.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Редагувати повідомлення';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Відкриває редактор для надісланих вами повідомлень. На інші повідомлення не впливає.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Нічого';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Подвійне торкання вимкнено.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Проведення справа наліво';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Відповідь проведенням';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Проведіть по повідомленню, щоб відповісти, а утримуйте власне повідомлення, щоб відредагувати його.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Показати відомості про канал';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Проведіть по повідомленню або торкніться заголовка каналу, щоб відкрити відомості про канал на бічній панелі.';

  @override
  String get chatMessageEdit => 'Редагувати повідомлення';

  @override
  String get chatMessageReply => 'Відповісти';

  @override
  String get notificationReplyPlaceholder => 'Повідомлення';

  @override
  String get notificationReplyFailed => 'Не вдалося надіслати відповідь';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Повідомлення';

  @override
  String get notificationChannelDirectMessages => 'Особисті повідомлення';

  @override
  String get notificationChannelForumPosts => 'Нові дописи на форумі';

  @override
  String get notificationChannelMessagesSilent => 'Повідомлення без звуку';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Особисті повідомлення без звуку';

  @override
  String get notificationChannelDescription => 'Повідомлення та сповіщення';

  @override
  String get notificationNewMessageFallback => 'Нове повідомлення';

  @override
  String get notificationLocalUserName => 'Я';

  @override
  String get notificationGroupDmTitle => 'Груповий чат';

  @override
  String get notificationUnknownSender => 'Невідомо';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get chatMessageForward => 'Переслати';

  @override
  String get forwardMessageTitle => 'Переслати повідомлення';

  @override
  String get forwardSearchHint => 'Шукати канали або приватні повідомлення';

  @override
  String get forwardDirectMessagesSection => 'Особисті повідомлення';

  @override
  String get forwardCommentHint => 'Додати коментар (необов’язково)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Надіслати ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Канали не знайдено';

  @override
  String get forwardSuccessToast => 'Повідомлення переслано';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Коментарі недоступні, оскільки в вибраному каналі увімкнено повільний режим.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Очікування завершення повільного режиму в одному або кількох вибраних каналах.';

  @override
  String get slowmodeRateLimitedTitle => 'Повільний режим активний';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Увімкнено повільний режим — зачекайте $duration, перш ніж надсилати наступне повідомлення.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Пряме завантаження вимкнено під час повільного режиму.';

  @override
  String get shareMediaTitle => 'Поділитися в';

  @override
  String get shareMediaMessageHint => 'Додайте необов\'язкове повідомлення…';

  @override
  String get shareMediaSendButton => 'Надіслати';

  @override
  String get shareMediaSuccessToast => 'Медіа надіслано';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Надіслано до $count призначення';
  }

  @override
  String get shareMediaFailedToast => 'Не вдалося надіслати медіа';

  @override
  String get forwardDestinationNoSendPermission =>
      'Ви не можете надсилати повідомлення тут';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Ви не можете вставляти посилання тут';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Ви не можете прикріплювати файли тут';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Надсилання повідомлень у цій спільноті вимкнено';

  @override
  String get forwardDestinationTimedOut =>
      'Ви перебуваєте в режимі очікування в цій спільноті';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Повільний режим – зачекайте $remaining';
  }

  @override
  String get chatMessageCopyText => 'Копіювати повідомлення';

  @override
  String get chatMessageCopyEmbedText => 'Скопіювати текст вбудовування';

  @override
  String get chatMessageTranslate => 'Перекласти';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Перекладено з $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Переглянути оригінал';

  @override
  String get chatMessageSeeTranslation => 'Переглянути переклад';

  @override
  String get chatMessageTranslating => 'Переклад…';

  @override
  String get chatMessageTranslateFailed =>
      'Не вдалося перекласти це повідомлення.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Переклад недоступний на цьому пристрої.';

  @override
  String get chatMessageSpeak => 'Озвучити повідомлення';

  @override
  String get chatMessageStopSpeaking => 'Зупинити озвучення';

  @override
  String get chatMessagePin => 'Закріпити повідомлення';

  @override
  String get chatMessageUnpin => 'Відкріпити повідомлення';

  @override
  String get chatMessageUnpinIt => 'Відкріпити';

  @override
  String get chatMessageBookmark => 'Додати в закладки';

  @override
  String get chatMessageRemoveBookmark => 'Видалити із закладок';

  @override
  String get chatMessageMarkAsUnread => 'Позначити як непрочитане';

  @override
  String get chatMessageCopyMessageLink =>
      'Копіювати посилання на повідомлення';

  @override
  String get chatMessageOpenLink => 'Відкрити посилання';

  @override
  String get chatMessageCopyLink => 'Копіювати посилання';

  @override
  String get chatMessageCopyMessageId => 'Копіювати ID повідомлення';

  @override
  String get chatMessageViewReactions => 'Переглянути реакції';

  @override
  String get chatMessageRemoveAllReactions => 'Видалити всі реакції';

  @override
  String get chatMessageDebug => 'Налагодження повідомлення';

  @override
  String get messageAlertNote => 'Примітка';

  @override
  String get messageAlertTip => 'Підказка';

  @override
  String get messageAlertImportant => 'Важливо';

  @override
  String get messageAlertWarning => 'Попередження';

  @override
  String get messageAlertCaution => 'Обережно';

  @override
  String get chatMessageDebugSheetTitle => 'Налагодження повідомлення';

  @override
  String get chatMessageDebugCopyJson => 'Скопіювати JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON повідомлення скопійовано в буфер обміну';

  @override
  String get chatReactionsSheetTitle => 'Реакції';

  @override
  String get chatReactionsSheetEmpty => 'Ще ніхто не поставив цю реакцію.';

  @override
  String get chatReactionAddFailed => 'Не вдалося додати реакцію';

  @override
  String get chatReactionRemoveFailed => 'Не вдалося видалити реакцію';

  @override
  String get chatMessageReport => 'Поскаржитися на повідомлення';

  @override
  String get reportFlowTitleMessage => 'Поскаржитися на повідомлення';

  @override
  String get reportFlowTitleUserProfile => 'Поскаржитися на профіль';

  @override
  String get reportFlowTitleCommunity => 'Поскаржитися на спільноту';

  @override
  String get reportFlowSummaryTitle => 'Перевірте свою скаргу';

  @override
  String get reportFlowSummarySubtitle =>
      'Переконайтеся, що все виглядає правильно, перш ніж надіслати.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Скаржтеся лише на те, що, на вашу щиру думку, порушує правила. Зловживання скаргами суперечить нашим $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'правил спільноти';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Скаржтеся лише на те, що, на вашу щиру думку, порушує правила, і, будь ласка, не надсилайте одну й ту саму скаргу двічі.';

  @override
  String get reportFlowSelectedMessage => 'Повідомлення, на яке ви скаржитеся';

  @override
  String get reportFlowSelectedPerson => 'Людина, на яку ви скаржитеся';

  @override
  String get reportFlowSelectedCommunity => 'Спільнота, на яку ви скаржитеся';

  @override
  String get reportFlowReportCategory => 'Ваші відповіді';

  @override
  String get reportFlowSubmit => 'Надіслати скаргу';

  @override
  String get reportFlowBack => 'Назад';

  @override
  String get reportFlowNext => 'Далі';

  @override
  String get reportFlowDone => 'Готово';

  @override
  String get reportFlowThankYouTitle => 'Скаргу надіслано';

  @override
  String get reportFlowThankYouNoReportTitle => 'Дякуємо, що повідомили про це';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Команда безпеки $productName розгляне вашу скаргу. Ми не розкриватимемо, що її надіслали ви.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Адміністратори цього екземпляра розглянуть вашу скаргу. Ми не розкриватимемо, що її надіслали ви.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Дякуємо, що повідомили нам. Це саме по собі не порушує наших правил, тому ми не надіслали скаргу. Якщо це спрямовано на когось або містить образливі вислови, поскаржтеся ще раз і виберіть «Образливий або шкідливий вміст».';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Дякуємо, що повідомили нам. Це саме по собі не порушує наших правил, тому ми не надіслали скаргу.';

  @override
  String get reportFlowMoreYouCanDo => 'Ваші варіанти';

  @override
  String reportFlowBlockName(String name) {
    return 'Заблокувати $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Приховує їхні повідомлення та забороняє надсилати вам особисті повідомлення';

  @override
  String get reportFlowBlockButton => 'Заблокувати';

  @override
  String get reportFlowBlockedButton => 'Заблоковано';

  @override
  String get reportFlowUrgentBanner =>
      'Якщо хтось перебуває в безпосередній небезпеці, спершу зверніться до місцевих екстрених служб.';

  @override
  String get reportFlowLoadFailed => 'Не вдалося завантажити форму скарги.';

  @override
  String get reportFlowTryAgain => 'Спробувати ще раз';

  @override
  String get reportFlowOutdated =>
      'Форма скарги змінилася. Будь ласка, почніть спочатку.';

  @override
  String get reportFlowAlreadyReported =>
      'Ви вже скаржилися на це повідомлення.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Ви вже скаржилися на цей профіль сьогодні.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Ви вже скаржилися на цю спільноту.';

  @override
  String get reportFlowRateLimited =>
      'Ви надто швидко надсилаєте скарги. Спробуйте пізніше.';

  @override
  String get reportFlowSubmitFailed =>
      'Вашу скаргу не вдалося надіслати. Спробуйте ще раз.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Щоб надсилати скарги, зареєструйте свій обліковий запис і підтвердьте електронну пошту.';

  @override
  String get chatMessageSuppressEmbeds => 'Приховати вбудований вміст';

  @override
  String get chatMessageUnsuppressEmbeds => 'Показати вбудований вміст';

  @override
  String get chatMessageDelete => 'Видалити повідомлення';

  @override
  String get chatMessageDeleteConfirmTitle => 'Видалити повідомлення';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Ви впевнені, що хочете видалити це повідомлення?';

  @override
  String get chatMessageDeleteAttachment => 'Видалити вкладення';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Ви впевнені, що хочете видалити це вкладення?';

  @override
  String get chatMessageEditAttachmentAltText =>
      'Редагувати альтернативний текст';

  @override
  String get chatMessageMore => 'Більше';

  @override
  String get chatEditingMessage => 'Редагування повідомлення';

  @override
  String get chatReplyOriginalDeleted => 'Вихідне повідомлення видалено';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Не вдалося завантажити вихідне повідомлення';

  @override
  String get chatReplyAttachedMedia =>
      'Повідомлення містить вкладені медіафайли';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count заблокованих повідомлень',
      one: '$count заблоковане повідомлення',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count потенційних спам-повідомлень',
      one: '$count потенційний спам-повідомлення',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Відповідь приховано, оскільки автора початкового повідомлення заблоковано.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Відповідь приховано, оскільки автора початкового повідомлення позначено як спамера.';

  @override
  String get devMarkAsSpamLocally => 'Позначити як спам локально';

  @override
  String get devIgnoreSpamFlag => 'Ігнорувати позначку спаму';

  @override
  String get chatMessagesLoadError => 'Не вдалося завантажити повідомлення.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Не вдалося завантажити повідомлення';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Перевизначити налаштування згадок?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname надає перевагу відповідям із @згадкою. Усе одно надіслати без згадки?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname надає перевагу відповідям без @згадки. Усе одно надіслати зі згадкою?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ігнорувати налаштування';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Натисніть, щоб вимкнути згадку користувача, якому ви відповідаєте.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Натисніть, щоб увімкнути згадку користувача, якому ви відповідаєте.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Згадати користувача, якому відповідають';

  @override
  String get chatReplyMentionOn => 'УВІМК.';

  @override
  String get chatReplyMentionOff => 'ВИМК.';

  @override
  String chatReplyingTo(String authorName) {
    return 'Відповідь для $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Переслано з $source';
  }

  @override
  String get chatForwardedLabel => 'Переслано';

  @override
  String get chatForwardedFromLabel => 'Переслано з';

  @override
  String get chatReplyCancel => 'Скасувати відповідь';

  @override
  String get chatEditMessageHint => 'Редагувати повідомлення';

  @override
  String get chatEditNoChanges => 'Немає змін для збереження';

  @override
  String get chatEditFailed => 'Ваше повідомлення не оновилося';

  @override
  String get chatEditFailedEditAgain => 'Редагувати знову';

  @override
  String get chatChannelNotReady =>
      'Цей канал ще не готовий. Спробуйте ще раз за мить.';

  @override
  String get chatMessageEdited => '(змінено)';

  @override
  String get chatMessageSilent =>
      'Це було повідомлення @silent. \"@silent\" — це команда, її не слід перекладати.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Сьогодні о $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Учора о $time';
  }

  @override
  String get mediaViewerImagePreview => 'Попередній перегляд зображення';

  @override
  String get mediaViewerClose => 'Закрити перегляд медіа';

  @override
  String get mediaViewerOpenInBrowser => 'Відкрити в браузері';

  @override
  String get mediaViewerOptions => 'Параметри медіа';

  @override
  String get mediaViewerCopyLink => 'Копіювати посилання';

  @override
  String get mediaViewerForward => 'Переслати';

  @override
  String get mediaViewerZoomIn => 'Збільшити масштаб';

  @override
  String get mediaViewerZoomOut => 'Зменшити масштаб';

  @override
  String get mediaViewerPreviousAttachment => 'Попереднє вкладення';

  @override
  String get mediaViewerNextAttachment => 'Наступне вкладення';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Вкладення $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Закрити';

  @override
  String get videoPlayerPlay => 'Відтворити';

  @override
  String get videoPlayerPause => 'Пауза';

  @override
  String get videoPlayerVolume => 'Гучність';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Швидкість відтворення ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'На весь екран';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Перемкнути елементи керування відео';

  @override
  String get chatAttachmentVideoMute => 'Вимкнути звук відео';

  @override
  String get chatAttachmentVideoUnmute => 'Увімкнути звук відео';

  @override
  String get chatAttachmentVideoPlay => 'Відтворити відео';

  @override
  String get chatAttachmentVideoPause => 'Призупинити відео';

  @override
  String get chatAttachmentVideoProgress => 'Прогрес відео';

  @override
  String get chatVideoPlaybackFailed => 'Не вдалося відтворити це відео.';

  @override
  String get chatImageCouldNotLoad => 'Не вдалося завантажити це зображення.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Сповістити користувачів із цією роллю, які мають дозвіл на перегляд цього каналу.';

  @override
  String get composerAutocompleteSuggestions => 'Пропозиції';

  @override
  String get composerAutocompleteCommandsHeading => 'Команди';

  @override
  String get composerAutocompleteChoicesHeading => 'Варіанти';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Необов\'язкові аргументи';

  @override
  String get composerAutocompleteMediaHeading => 'Медіа';

  @override
  String get composerAutocompleteStickersHeading => 'Стікери';

  @override
  String get composerAutocompleteEmojisHeading => 'Емоджі';

  @override
  String get composerAutocompleteGifsHeading => 'GIF-файли';

  @override
  String get composerAutocompleteNoGifs => 'GIF не знайдено';

  @override
  String get composerCommandShrugDescription =>
      'Додає ¯\\_(ツ)_/¯ до вашого повідомлення.';

  @override
  String get composerCommandTableflipDescription =>
      'Додає (╯°□°)╯︵ ┻━┻ до вашого повідомлення.';

  @override
  String get composerCommandUnflipDescription =>
      'Додає ┬─┬ ノ( ゜-゜ノ) до вашого повідомлення.';

  @override
  String get composerCommandMeDescription =>
      'Надіслати повідомлення дії (відображається курсивом).';

  @override
  String get composerCommandSpoilerDescription =>
      'Надіслати повідомлення зі спойлером (загортає в теги спойлера).';

  @override
  String get composerCommandTtsDescription =>
      'Надіслати повідомлення з озвученням тексту.';

  @override
  String get composerCommandNickDescription =>
      'Змінити свій псевдонім у цій спільноті.';

  @override
  String get composerCommandKickDescription =>
      'Вигнати учасника з цієї спільноти.';

  @override
  String get composerCommandBanDescription =>
      'Заблокувати учасника в цій спільноті.';

  @override
  String get composerCommandMsgDescription =>
      'Надіслати особисте повідомлення користувачу.';

  @override
  String get composerCommandSavedDescription =>
      'Надіслати збережений медіафайл.';

  @override
  String get composerCommandStickerDescription => 'Надіслати стікер.';

  @override
  String get composerCommandGifDescription => 'Знайти та надіслати GIF.';

  @override
  String get composerCommandMemberOption =>
      'Учасник, до якого застосувати команду.';

  @override
  String get composerCommandReasonOption => 'Причина (необов\'язково).';

  @override
  String get composerCommandMessageOption => 'Повідомлення для надсилання.';

  @override
  String get composerCommandQueryOption => 'Що шукати.';

  @override
  String get composerCommandNicknameOption =>
      'Ваш новий псевдонім або залиште порожнім, щоб скинути його.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Скільки останніх повідомлень учасника видалити.';

  @override
  String get composerCommandDeleteMessagesNone => 'Не видаляти жодних';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Попередні $count дні';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'За останні 24 години';

  @override
  String get composerCommandOptionRequired =>
      'Цей параметр обов\'язковий. Укажіть значення.';

  @override
  String get composerCommandClear => 'Очистити команду';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Ви змінили свій псевдонім у цій спільноті з **$previousNickname** на **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Невідомий користувач';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Не вдалося надіслати повідомлення **$username**. Можливо, в них вимкнено особисті повідомлення, або вас заблокували.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+ $count більше';
  }

  @override
  String get addGuildModalTitle => 'Додати спільноту';

  @override
  String get addGuildModalLandingDescription =>
      'Створіть нову спільноту або приєднайтеся до наявної.';

  @override
  String get addGuildCreateCommunity => 'Створити спільноту';

  @override
  String get addGuildJoinCommunity => 'Приєднатися до спільноти';

  @override
  String get addGuildImportDiscordTemplate => 'Імпортувати шаблон Discord';

  @override
  String get addGuildJoinTitle => 'Приєднатися до спільноти';

  @override
  String get addGuildJoinDescription =>
      'Введіть посилання-запрошення, щоб приєднатися до спільноти.';

  @override
  String get addGuildInviteLinkLabel => 'Посилання-запрошення';

  @override
  String get addGuildJoinSubmit => 'Приєднатися до спільноти';

  @override
  String get addGuildInviteInvalid =>
      'Це запрошення недійсне або термін його дії закінчився.';

  @override
  String get addGuildCreateTitle => 'Створити спільноту';

  @override
  String get addGuildCreateDescription =>
      'Створіть спільноту для спілкування з друзями.';

  @override
  String get addGuildCreateNameLabel => 'Назва спільноти';

  @override
  String get addGuildCreateSubmit => 'Створити спільноту';

  @override
  String get addGuildCreateFailed =>
      'Не вдалося створити спільноту. Спробуйте ще раз.';

  @override
  String get addGuildCreateClaimTitle => 'Зареєструйте свій обліковий запис';

  @override
  String get addGuildCreateClaimDescription =>
      'Щоб створити спільноту, потрібно зареєструвати свій обліковий запис.';

  @override
  String get addGuildCreateVerifyTitle => 'Підтвердьте свою електронну пошту';

  @override
  String get addGuildCreateVerifyDescription =>
      'Щоб створити спільноту, потрібно підтвердити свою електронну адресу.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Анімовані іконки не підтримуються під час створення нової спільноти. Використовуйте статичне зображення.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Створюючи спільноту, ви погоджуєтеся дотримуватися та підтримувати ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Правила спільноти $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'На цьому сервері вже є одна спільнота, тому створювати додаткові не можна.';

  @override
  String get addGuildCreateChangeIcon => 'Змінити іконку';

  @override
  String get addGuildCreateIconLabel => 'Іконка спільноти';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Макс. 10 МБ. Рекомендовано: 512×512 пікс.';

  @override
  String get addGuildImportDescription =>
      'Вставте URL-адресу шаблону Discord, щоб імпортувати його структуру до нової спільноти.';

  @override
  String get addGuildImportUrlLabel => 'URL шаблону';

  @override
  String get addGuildImportUrlInvalid =>
      'Введіть дійсну URL-адресу або код шаблону Discord.';

  @override
  String get addGuildImportFetchFailed =>
      'Не вдалося отримати шаблон спільноти. Можливо, шаблон не існує або зовнішня служба недоступна.';

  @override
  String get addGuildImportInvalidResponse =>
      'Це не схоже на дійсну відповідь шаблону.';

  @override
  String get addGuildImportTemplateLabel => 'Шаблон';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount текстових, $voiceChannelCount голосових, $categoryCount категорій, $roleCount ролей';
  }

  @override
  String get addGuildImportRemoveIcon => 'Видалити іконку';

  @override
  String get addGuildImportTemplateInvalid =>
      'Дані шаблону спільноти недійсні або мають неправильний формат.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Видалити всі реакції';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Ви впевнені, що хочете видалити всі реакції з цього повідомлення?';

  @override
  String get chatMessagePinConfirm => 'Закріпити';

  @override
  String get chatMessagePinConfirmDescription =>
      'Закріпити це повідомлення в каналі, щоб його бачили всі.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Відкріпити повідомлення';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Надіслати це закріплене повідомлення назад у минуле?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username закріпив $messageLink у цьому каналі. Переглянути $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'повідомлення';

  @override
  String get systemPinMessageAllPinsLink => 'усі закріплені повідомлення';

  @override
  String get channelPinsEmptyTitle => 'Немає закріплених повідомлень';

  @override
  String get channelPinsEmptyDescription =>
      'Закріплені повідомлення відображаються тут.';

  @override
  String get channelDetailsFallbackTitle => 'Деталі';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Груповий приватний чат · $count учасників';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Закрити розмову з $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Вийти з $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Налаштування каналу';

  @override
  String get channelDetailsGroupSettingsTitle => 'Налаштування групи';

  @override
  String get channelDetailsDmSettingsTitle => 'Налаштування приватного чату';

  @override
  String get channelDetailsInvitePeople => 'Запросити людей';

  @override
  String get channelDetailsCopyLink => 'Копіювати посилання';

  @override
  String get channelMenuCopyChannelLink => 'Копіювати посилання на канал';

  @override
  String get channelMenuCopyRedirectLink =>
      'Копіювати посилання для переадресації';

  @override
  String get channelDetailsAddFriendsToGroup => 'Додати друзів у групу';

  @override
  String get channelDetailsGroupInvites => 'Запрошення в групу';

  @override
  String get channelDetailsEditChannel => 'Редагувати канал';

  @override
  String get channelDetailsDeleteChannel => 'Видалити канал';

  @override
  String get channelSettingsEditCategory => 'Редагувати категорію';

  @override
  String get channelSettingsTabOverview => 'Огляд';

  @override
  String get channelSettingsTabPermissions => 'Дозволи';

  @override
  String get channelSettingsTabInvites => 'Запрошення';

  @override
  String get channelSettingsTabWebhooks => 'Вебхуки';

  @override
  String get channelSettingsDeleteChannel => 'Видалити канал';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Ви впевнені, що хочете видалити $channelName? Це неможливо скасувати.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Ви впевнені, що хочете видалити $categoryName? Це неможливо скасувати.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Видалити категорію';

  @override
  String get channelSettingsChannelUpdated => 'Канал оновлено';

  @override
  String get channelSettingsChannelName => 'Назва каналу';

  @override
  String get channelSettingsCategoryName => 'Назва категорії';

  @override
  String get channelSettingsMyCategory => 'Моя категорія';

  @override
  String get categoryExpandCategory => 'Розгорнути категорію';

  @override
  String get categoryCollapseCategory => 'Згорнути категорію';

  @override
  String get categoryExpandAllCategories => 'Розгорнути всі категорії';

  @override
  String get categoryCollapseAllCategories => 'Згорнути всі категорії';

  @override
  String get categoryMuteCategory => 'Вимкнути сповіщення категорії';

  @override
  String get categoryUnmuteCategory => 'Увімкнути сповіщення категорії';

  @override
  String get categoryCopyCategoryId => 'Копіювати ID категорії';

  @override
  String get categoryIdCopied => 'Ідентифікатор категорії скопійовано';

  @override
  String get channelSettingsChannelNamePlaceholder => 'загальні';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Тема';

  @override
  String get channelSettingsTopicPlaceholder => 'Додати тему до цього каналу';

  @override
  String get channelSettingsInsertEmoji => 'Вставити емоджі';

  @override
  String get channelSettingsTopicTooLongTitle => 'Тема каналу задовга.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Скоротіть тему та спробуйте ще раз.';

  @override
  String get channelSettingsSlowmode => 'Повільний режим';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Час між повідомленнями. «$bypassSlowmodePermissionLabel» може це обійти.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Вимкнено';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds секунд';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes хв';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours год.';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute хвилина';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour година';
  }

  @override
  String get channelSettingsVoiceQuality => 'Якість голосу';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Вища частота дискретизації = краща якість і вище використання трафіку.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits кбіт/с';
  }

  @override
  String get channelSettingsParticipantLimit => 'Обмеження учасників';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Максимальна кількість учасників, які можуть приєднатися одночасно. 0 означає без обмежень.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count учасників',
      one: '$count учасник',
      zero: '∞ Без обмежень',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Ліміт підключень';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Максимальна кількість активних з\'єднань, які один учасник може підтримувати в цьому каналі.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count з\'єднань',
      one: '$count з\'єднання',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Голосовий регіон';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Виберіть голосовий регіон для цього каналу. Автоматичний вибирає найближчий регіон.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Автоматично';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Не вдалося завантажити голосові регіони';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Спробуйте ще раз за мить.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Заборонити налаштування рівня $scopeLevel для цього каналу. Контент для дорослих буде показуватися за захисним екраном перед входом.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Успадкувати';

  @override
  String get channelSettingsMatureContentOn => 'Увімкнено';

  @override
  String get channelSettingsMatureContentOff => 'Вимкнено';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Позначає цей канал як такий, що містить контент для дорослих.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Залишити цей канал відкритим для контенту для дорослих.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Успадковано від $inheritedSourceLabel: увімкнено';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Успадковано від $inheritedSourceLabel: вимкнено';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Категорія';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Спільнота';

  @override
  String get channelSettingsContentWarningToggle =>
      'Показувати попередження про вміст у цьому каналі';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Увімкнути запит на згоду перед входом у цей канал.';

  @override
  String get channelSettingsContentWarningText => 'Власний текст попередження';

  @override
  String get channelSettingsContentWarningDefault =>
      'Тут міститься делікатний вміст.';

  @override
  String get channelSettingsUnknownRole => 'Невідома роль';

  @override
  String get channelSettingsUnknownUser => 'Невідомий користувач';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Перевизначення доступу';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Редагувати доступ для $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Назад до перевизначень';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Налаштуйте базовий доступ для цього каналу';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Налаштуйте перевизначення для цієї ролі';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Налаштуйте перевизначення для цього учасника';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Пошук дозволів…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Доступ до каналу оновлено';

  @override
  String get channelSettingsPermissionsTitle => 'Керування доступом';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Цей канал синхронізовано з батьківською категорією ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Цей канал не синхронізовано з батьківською категорією ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Синхронізувати з категорією';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Канал синхронізовано з батьківською категорією';

  @override
  String get channelSettingsPermissionsAddOverride => 'Додати перевизначення';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Пошук ролей або учасників…';

  @override
  String get channelSettingsDeleteInvite => 'Видалити запрошення';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Видалити це запрошення? Цю дію не можна скасувати.';

  @override
  String get channelSettingsCopyInviteCode => 'Копіювати код запрошення';

  @override
  String get channelSettingsCopyInviteUrl => 'Копіювати посилання-запрошення';

  @override
  String get channelSettingsWebhookCreated => 'Вебхук створено';

  @override
  String get channelSettingsWebhookCreateFailed => 'Не вдалося створити вебхук';

  @override
  String get channelSettingsCreateWebhook => 'Створити вебхук';

  @override
  String get channelSettingsInvitesDescription =>
      'Керуйте посиланнями-запрошеннями для цього каналу.';

  @override
  String get channelSettingsInvitesCreate => 'Створити запрошення';

  @override
  String get channelSettingsInvitesEmpty => 'Немає посилань-запрошень';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Цей канал ще не має посилань-запрошень. Створіть одне, щоб запросити людей на цей канал.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Під час завантаження посилань-запрошень для цього каналу сталася помилка. Спробуйте ще раз.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Керуйте вхідними вебхуками, які можуть надсилати повідомлення в цей канал.';

  @override
  String get channelSettingsWebhooksEmpty => 'Вебхуків немає';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Для цього каналу не налаштовано жодних вебхуків. Створіть вебхук, щоб дозволити зовнішнім застосункам надсилати повідомлення.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Цей канал не підтримує вебхуки.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Щоб переглядати та редагувати вебхуки для цього каналу, вам потрібен дозвіл \"$permission\".';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Не вдалося завантажити вебхуки';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Під час завантаження вебхуків для цього каналу сталася помилка. Спробуйте ще раз.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Створено $creator $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Аватар';

  @override
  String get channelSettingsWebhooksUploadImage => 'Завантажити зображення';

  @override
  String get channelSettingsWebhooksRemove => 'Видалити';

  @override
  String get channelSettingsWebhooksName => 'Назва';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Назва вебхука';

  @override
  String get channelSettingsWebhooksChannel => 'Канал';

  @override
  String get channelSettingsWebhooksUrl => 'URL вебхука';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Копіювати URL вебхука';

  @override
  String get channelSettingsWebhooksDelete => 'Видалити вебхук';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Не вдалося видалити цей вебхук';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Видалити цей вебхук? Це неможливо скасувати.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Спробуйте ще раз за мить.';

  @override
  String get channelMenuOpenChat => 'Відкрити чат';

  @override
  String get channelMenuDuplicateChannel => 'Дублювати канал';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Новий канал отримає дозволи з каналу $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Новий голосовий канал отримає дозволи, ліміт користувачів і бітрейт з каналу $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Перемістити до категорії';

  @override
  String get channelMenuNoCategory => 'Без категорії';

  @override
  String get channelMoveCategoryFullTitle => 'Категорія заповнена';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Ця категорія вже містить максимальну кількість каналів: $maxChannelsPerCategory.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Скинути стан згоди на показ контенту для дорослих';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Видалити ваші повідомлення в цьому каналі?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Це назавжди видалить усі повідомлення, які ви коли-небудь надсилали в цьому каналі. Цю дію не можна скасувати.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Видалити мої повідомлення';

  @override
  String get channelMenuDeletedYourMessages => 'Ви видалили свої повідомлення';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Не вдалося видалити ваші повідомлення';

  @override
  String get channelDetailsSystemMessage => 'Системне повідомлення';

  @override
  String get channelDetailsTextChannel => 'Текстовий канал';

  @override
  String get channelDetailsVoiceChannel => 'Голосовий канал';

  @override
  String get channelDetailsCategory => 'Категорія';

  @override
  String get channelDetailsLinkChannel => 'Прив\'язати канал';

  @override
  String get channelDetailsGenericChannel => 'Канал';

  @override
  String get channelDetailsMutedConversation => 'Вимкнути сповіщення';

  @override
  String get channelDetailsUnmutedConversation => 'Розмову розм\'ючено';

  @override
  String get channelDetailsMutedChannel => 'Канал вимкнено';

  @override
  String get channelDetailsUnmutedChannel => 'Канал розблоковано';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Налаштування сповіщень оновлено';

  @override
  String get channelDetailsTabMembers => 'Учасники';

  @override
  String get channelDetailsTabPins => 'Закріплені';

  @override
  String get channelDetailsActionMute => 'Вимкнути сповіщення';

  @override
  String get channelDetailsActionUnmute => 'Увімкнути сповіщення';

  @override
  String get channelDetailsActionSearch => 'Пошук';

  @override
  String get channelDetailsActionMore => 'Більше';

  @override
  String get channelDetailsMembersEmptyTitle => 'Немає учасників';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Учасники з’являться тут, щойно дані спільноти буде завантажено.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Ви не можете переглядати учасників';

  @override
  String get memberListPermissionDeniedBody =>
      'Ви не можете переглядати учасників цього каналу в цій спільноті';

  @override
  String get memberListUnavailableTitle => 'Список учасників недоступний';

  @override
  String get memberListUnavailableBody =>
      'Списки учасників тимчасово недоступні в цій спільноті';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Не вдалося завантажити закріплені повідомлення';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Учасники з дозволом «Закріплювати повідомлення» можуть закріплювати повідомлення, щоб їх бачили всі.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Ви можете закріплювати повідомлення в цій розмові, щоб їх бачили всі.';

  @override
  String get channelDetailsPinsEndReached => 'Ви досягли кінця';

  @override
  String get channelHeaderPinnedMessages => 'Закріплені повідомлення';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Закріплені повідомлення, непрочитані';

  @override
  String get channelHeaderMemberList => 'Список учасників';

  @override
  String get channelHeaderInbox => 'Вхідні';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Налаштування сповіщень, вимкнено звук';

  @override
  String get channelHeaderOpenDetails => 'Відкрити відомості про канал';

  @override
  String get channelDetailsSearchTitle => 'Пошук';

  @override
  String get channelDetailsSearchHint => 'Пошук повідомлень';

  @override
  String get channelDetailsSearchFilterFrom => 'Від';

  @override
  String get channelDetailsSearchFilterHas => 'Містить';

  @override
  String get channelDetailsSearchFilterIn => 'У';

  @override
  String get channelDetailsSearchFilterMentions => 'Згадки';

  @override
  String get channelDetailsSearchFilterMore => 'Більше';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Активна';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count канали';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count користувачів';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Користувач';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Бот';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Вебхук';

  @override
  String get channelDetailsSearchFilterByChannel => 'Фільтрувати за каналом';

  @override
  String get channelDetailsSearchChannelsHint => 'Пошук каналів';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Канали не знайдено';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Закріплені';

  @override
  String get channelDetailsSearchPinnedTrue => 'Лише закріплені';

  @override
  String get channelDetailsSearchPinnedFalse => 'Виключити закріплені';

  @override
  String get channelDetailsSearchClearFilter => 'Очистити';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Тип автора';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Дата';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Режим дати';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Виберіть дату';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Посилання на хост';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Назва файлу містить';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Розширення файлу';

  @override
  String get channelDetailsSearchContentPoll => 'Опитування';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Повідомлення з опитуванням';

  @override
  String get channelDetailsSearchContentForward => 'Переслати';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Переслані повідомлення';

  @override
  String get channelDetailsSearchFilterSort => 'Сортування';

  @override
  String get channelHeaderSearchFiltersTitle => 'Фільтри пошуку';

  @override
  String get channelHeaderSearchRecentTitle => 'Останні пошуки';

  @override
  String get channelHeaderSearchUsersTitle => 'Користувачі';

  @override
  String get channelHeaderSearchChannelsTitle => 'Канали';

  @override
  String get channelHeaderSearchValuesTitle => 'Значення';

  @override
  String get channelHeaderSearchDatesTitle => 'Дати';

  @override
  String get channelHeaderSearchDefaultBadge => 'Типово';

  @override
  String get channelHeaderSearchClearHistory => 'Очистити';

  @override
  String get channelSearchRemoveRecent => 'Видалити з нещодавніх пошуків';

  @override
  String get channelSearchFiltersButton => 'Фільтри';

  @override
  String get channelSearchFilterMenuTitle => 'Фільтрувати результати';

  @override
  String get channelSearchFilterFromLabel => 'Від певної людини';

  @override
  String get channelSearchFilterMentionsLabel => 'Згадує певну людину';

  @override
  String get channelSearchFilterHasLabel =>
      'Містить посилання, файл або вбудований вміст';

  @override
  String get channelSearchFilterInLabel => 'У певному каналі';

  @override
  String get channelSearchFilterDuringLabel => 'Надіслано в певну дату';

  @override
  String get channelSearchFilterBeforeLabel => 'Надіслано до певної дати';

  @override
  String get channelSearchFilterAfterLabel => 'Надіслано після певної дати';

  @override
  String get channelSearchFilterPinnedLabel => 'Закріплені чи не закріплені';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'За типом автора';

  @override
  String get channelSearchDateToday => 'Сьогодні';

  @override
  String get channelSearchDateYesterday => 'Учора';

  @override
  String get channelSearchTabMessages => 'Повідомлення';

  @override
  String get channelSearchTabImages => 'Зображення';

  @override
  String get channelSearchTabPins => 'Закріплені';

  @override
  String get channelSearchTabLinks => 'Посилання';

  @override
  String get channelSearchTabFiles => 'Файли';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'користувач';

  @override
  String get channelHeaderSearchFilterDescMentions => 'користувач';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'посилання, вбудовані елементи, зображення, відео, звук, файл, стікер, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'дата або діапазон дат';

  @override
  String get channelHeaderSearchFilterDescOn => 'дата або діапазон дат';

  @override
  String get channelHeaderSearchFilterDescDuring => 'дата або діапазон дат';

  @override
  String get channelHeaderSearchFilterDescAfter => 'дата або діапазон дат';

  @override
  String get channelHeaderSearchFilterDescIn => 'канал';

  @override
  String get channelHeaderSearchFilterDescPinned => 'так чи ні';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'користувач, бот або вебхук';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'хост, наприклад example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'частина назви файлу вкладення';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'розширення файлу, наприклад, png';

  @override
  String get channelHeaderSearchFilterDescSort => 'за часом або релевантністю';

  @override
  String get channelHeaderSearchFilterDescOrder =>
      'за зростанням або спаданням';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString результатів',
      one: '$countString результат',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Фільтрувати за користувачем';

  @override
  String get channelDetailsSearchFilterByContent => 'Фільтрувати за вмістом';

  @override
  String get channelDetailsSearchSortBy => 'Сортувати результати за';

  @override
  String get channelDetailsSearchIn => 'Шукати в';

  @override
  String get channelDetailsSearchEmptyTitle => 'Шукати в цій розмові';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Введіть текст, автора або фільтр вмісту, щоб знайти повідомлення.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Повідомлення індексуються';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Спробуйте ще раз невдовзі, коли пошук завершить індексацію цієї області.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Немає результатів';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Спробуйте інші пошукові запити або фільтри.';

  @override
  String get channelDetailsMembersOnline => 'Онлайн';

  @override
  String get channelDetailsMembersOffline => 'Не в мережі';

  @override
  String get channelDetailsMemberYou => 'Ви';

  @override
  String get channelDetailsSearchUsersHint => 'Шукати користувачів';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Введіть текст для пошуку учасників';

  @override
  String get channelDetailsSearchUsersEmpty => 'Користувачів не знайдено';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Немає доступних користувачів';

  @override
  String get channelDetailsDone => 'Готово';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Показати повідомлення, що містять:';

  @override
  String get channelDetailsRetry => 'Повторити';

  @override
  String get channelDetailsPinnedMessageTitle => 'Закріплене повідомлення';

  @override
  String get channelDetailsSearchResultTitle => 'Результат пошуку';

  @override
  String get channelDetailsJumpToMessage => 'Перейти до повідомлення';

  @override
  String get channelDetailsUnpinMessage => 'Відкріпити повідомлення';

  @override
  String get channelDetailsCopyMessageLink =>
      'Копіювати посилання на повідомлення';

  @override
  String get channelDetailsCopyMessageId => 'Копіювати ID повідомлення';

  @override
  String get channelDetailsMessageUnpinned => 'Повідомлення відкріплено';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Поточна спільнота';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Поточний приватний чат';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Усі спільноти';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Лише всі приватні чати';

  @override
  String get channelDetailsSearchScopeAllDms => 'Усі приватні чати';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Лише відкриті приватні чати';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Відкриті приватні чати';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Усі приватні чати + спільноти';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Відкриті приватні чати + спільноти';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Шукати лише в поточній спільноті';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Шукати лише в поточному чаті';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'У всіх спільнотах, до яких ви зараз долучені';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Лише в усіх приватних чатах, у яких ви коли-небудь були';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'У всіх приватних чатах, у яких ви коли-небудь були';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'У всіх відкритих приватних повідомленнях';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'У всіх відкритих вами особистих повідомленнях';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'У всіх особистих чатах та спільнотах, у яких ви зараз перебуваєте';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'У всіх відкритих приватних чатах + усіх спільнотах, у яких ви зараз перебуваєте';

  @override
  String get channelDetailsSearchSortNewest => 'Спочатку найновіші';

  @override
  String get channelDetailsSearchSortOldest => 'Спочатку найстаріші';

  @override
  String get channelDetailsSearchSortRelevance => 'Найрелевантніші';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Спочатку показувати найновіші повідомлення';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Спочатку показувати найстаріші повідомлення';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Спочатку показувати найрелевантніші повідомлення';

  @override
  String get channelDetailsSearchContentImage => 'Завантаження зображення';

  @override
  String get channelDetailsSearchContentVideo => 'Завантаження відео';

  @override
  String get channelDetailsSearchContentAudio => 'Завантаження аудіо';

  @override
  String get channelDetailsSearchContentFile => 'Завантаження файлу';

  @override
  String get channelDetailsSearchContentLink => 'Посилання';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Попередній перегляд посилання або вбудований вміст';

  @override
  String get channelDetailsSearchContentSticker => 'Стікер';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Лише завантажені зображення';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Лише завантажені відеофайли';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Лише завантажені аудіофайли';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Будь-яке завантажене вкладення';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL, введений у тексті повідомлення';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Згенеровані попередні перегляди та розширений вбудований вміст, а не завантажені файли';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Стікер, прикріплений до повідомлення';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count типи';
  }

  @override
  String get personalNotesTitle => 'Особисті нотатки';

  @override
  String get personalNotesSubtitle =>
      'Ваш особистий простір для думок і нагадувань';

  @override
  String groupDmWelcome(String displayName) {
    return 'Ласкаво просимо до $displayName. Додайте друзів, щоб розпочати групу.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Редагувати групу';

  @override
  String get groupDmWelcomeAddFriends => 'Додати друзів у групу';

  @override
  String get dmGroupInvites => 'Запрошення';

  @override
  String get groupDmEditTitle => 'Редагувати групу';

  @override
  String get groupDmGroupName => 'Назва групи';

  @override
  String get groupDmMyGroup => 'Моя група';

  @override
  String get groupDmGroupNameMaxLength =>
      'Назва групи не може перевищувати 100 символів';

  @override
  String get groupDmGroupIcon => 'Іконка групи';

  @override
  String get groupDmUploadIcon => 'Завантажити іконку';

  @override
  String get groupDmChangeIcon => 'Змінити іконку';

  @override
  String get groupDmRemoveIcon => 'Видалити іконку';

  @override
  String get groupDmUpdated => 'Групу оновлено';

  @override
  String get groupDmUpdateFailed =>
      'Не вдалося оновити групу. Спробуйте ще раз.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Анімовані іконки не підтримуються. Використовуйте статичне зображення.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Анімовані іконки не підтримуються';

  @override
  String get groupDmIconFileTooLargeTitle => 'Файл іконки завеликий';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Файл значка занадто великий. Виберіть файл розміром менше ніж $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Непідтримуваний формат значка';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Непідтримуваний тип файлу.';

  @override
  String get groupDmInvalidImage => 'Недійсне зображення';

  @override
  String get groupDmInvalidImageBody =>
      'Це зображення недійсне. Спробуйте інше.';

  @override
  String get groupDmAddFriends => 'Додати';

  @override
  String get groupDmOrSendInvite => 'або надішліть запрошення другові:';

  @override
  String get groupDmGenerateInviteLink => 'Згенерувати посилання-запрошення';

  @override
  String get groupDmCreateInvite => 'Створити';

  @override
  String get groupDmInviteExpires24Hours => 'Ваше запрошення дійсне 24 години';

  @override
  String get groupDmAddFriendFailed =>
      'Не вдалося додати цього друга до групи. Спробуйте ще раз.';

  @override
  String get groupDmGroupFull =>
      'Ця група заповнена. Видаліть когось, перш ніж додавати інших.';

  @override
  String get groupDmRateLimited =>
      'Ви надто поспішаєте. Зачекайте трохи й спробуйте знову.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Не вдалося створити посилання-запрошення. Спробуйте ще раз.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Не вдалося створити посилання-запрошення. Спробуйте ще раз.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Ви не маєте дозволу на створення запрошення в цьому каналі.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Ця спільнота досягла ліміту запрошень.';

  @override
  String get groupDmCopyInviteFailed =>
      'Не вдалося скопіювати посилання-запрошення';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Керувати запрошеннями може лише власник групи.';

  @override
  String get groupDmNoInvitesCreated => 'Запрошень не створено';

  @override
  String get groupDmLoadingInvites => 'Завантаження запрошень...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Не вдалося завантажити запрошення. Спробуйте ще раз.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Скасувати це запрошення? Цю дію не можна скасувати.';

  @override
  String get groupDmInviteRevoked => 'Запрошення скасовано';

  @override
  String get groupDmRemoveFromGroup => 'Видалити з групи';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Видалити $userName з групи?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Видалити';

  @override
  String get groupDmRemovedFromGroup => 'Видалено з групи';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName досі в групі. Спробуйте ще раз за мить.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Створено $name. Термін дії: $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Це початок $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Напишіть собі';

  @override
  String channelComposerHint(String channelName) {
    return 'Написати в #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Написати @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Написати в $groupName';
  }

  @override
  String get groupDmComposerHint => 'Група повідомлень';

  @override
  String get composerHint => 'Повідомлення';

  @override
  String get composerOpenExpressionPicker => 'Відкрити вибір емоджі';

  @override
  String get composerShowKeyboard => 'Показати клавіатуру';

  @override
  String get composerCloseAttachmentPanel => 'Закрити вибір файлів';

  @override
  String get composerSendMessage => 'Надіслати повідомлення';

  @override
  String get chatAttachmentPanelPhotos => 'Фотографії';

  @override
  String get chatAttachmentPanelFiles => 'Файли';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Потрібен доступ до фотогалереї';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Дозвольте доступ до фотогалереї, щоб переглядати та додавати нещодавні фото й відео.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Відкрити налаштування';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Тут показано лише фото й відео, якими ви дозволили поділитися.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Керувати';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', надсилається';

  @override
  String get messageAccessibilityFailedSuffix => ', не вдалося надіслати';

  @override
  String get messageAccessibilityAttachmentSummary => 'вкладення';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count вкладень';
  }

  @override
  String get messageAccessibilityImageSummary => 'зображення';

  @override
  String get messageAccessibilityVideoSummary => 'відео';

  @override
  String get messageAccessibilityAudioSummary => 'аудіофайл';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'стікер $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'файл $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'вкладення зі спойлером';

  @override
  String get messageAccessibilityEmbedSummary => 'вбудований елемент';

  @override
  String get messageAccessibilityEmptySummary => 'повідомлення';

  @override
  String get personalNotesPrivateSpace => 'Ваш приватний простір';

  @override
  String get purgePersonalNotes => 'Видалити особисті нотатки';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Це назавжди видалить кожне повідомлення та вкладення у ваших особистих нотатках. Це неможливо скасувати.';

  @override
  String get purgePersonalNotesConfirmButton => 'Очистити';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Видалено $count повідомлень з особистих нотаток';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Особисті нотатки вже були порожні';

  @override
  String get purgePersonalNotesFailed => 'Не вдалося очистити особисті нотатки';

  @override
  String get userSettingsGroupYourAccount => 'Ваш обліковий запис';

  @override
  String get userSettingsGroupBilling => 'Оплата';

  @override
  String get userSettingsGroupApplication => 'Застосунок';

  @override
  String get userSettingsGroupDeveloper => 'Для розробників';

  @override
  String get userSettingsGroupStaffOnly => 'Лише для персоналу';

  @override
  String get userSettingsSearchPlaceholder => 'Шукати налаштування…';

  @override
  String get userSettingsSearchClear => 'Очистити пошук';

  @override
  String get userSettingsSearchNoResults => 'Налаштувань не знайдено';

  @override
  String get userSettingsCopyLinkToSection => 'Копіювати посилання на розділ';

  @override
  String get userSettingsCopyLinkToPage => 'Копіювати посилання на сторінку';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Сторінка $productName';
  }

  @override
  String get userSettingsNavProfile => 'Профіль';

  @override
  String get userSettingsNavSecurityLogin => 'Безпека та вхід';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Подарунки';

  @override
  String get giftSettingsClaimAccountTitle =>
      'Зареєструйте свій обліковий запис';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Активуйте свій обліковий запис, щоб отримати або керувати кодами подарунків Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Активувати подарунок';

  @override
  String get giftSettingsRedeemDescription =>
      'Введіть подарунковий код, щоб активувати Plutonium для свого облікового запису.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Введіть код подарунка…';

  @override
  String get giftSettingsRedeemButton => 'Активувати';

  @override
  String get giftSettingsRedeemSuccess =>
      'Подарунок успішно активовано. Насолоджуйтесь Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Придбані подарунки';

  @override
  String get giftSettingsPurchasedDescription =>
      'Керуйте придбаними кодами подарунків Plutonium. Поділіться посиланням на подарунок з кимось особливим або активуйте його для себе!';

  @override
  String get giftSettingsEmptyTitle => 'Подарунків ще немає';

  @override
  String get giftSettingsEmptyDescription =>
      'Купуйте подарунки Plutonium на вкладці Plutonium, щоб поділитися з друзями.';

  @override
  String get giftSettingsGoToPlutonium => 'Перейти до Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Не вдалося завантажити інвентар подарунків';

  @override
  String get giftSettingsLoadFailedDescription => 'Спробуйте пізніше.';

  @override
  String get giftSettingsTryAgain => 'Спробувати ще раз';

  @override
  String get giftSettingsGiftUrl => 'Посилання на подарунок';

  @override
  String get giftSettingsCopy => 'Копіювати';

  @override
  String get giftSettingsCopied => 'Скопійовано';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Придбано $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Активовано $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Активовано користувачем $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Цей подарунок уже використано';

  @override
  String get giftSettingsRedeemForYourself => 'Активувати для себе';

  @override
  String get giftSettingsShareWithFriend => 'Поділитися з другом';

  @override
  String get premiumPlutoniumTagline =>
      'Розблокуйте вищі ліміти та ексклюзивні функції, підтримуючи незалежну платформу для спілкування.';

  @override
  String get premiumPurchaseMode => 'Режим покупки';

  @override
  String get premiumForMe => 'Для мене';

  @override
  String get premiumAsAGift => 'У подарунок';

  @override
  String get premiumMonthly => 'Щомісяця';

  @override
  String get premiumYearly => 'Щороку';

  @override
  String get premiumPerMonth => 'на місяць';

  @override
  String get premiumPerYear => 'на рік';

  @override
  String get premiumOneTimePurchase => 'одноразова покупка';

  @override
  String get premiumSave17 => 'Заощадьте 17%';

  @override
  String get premiumUpgradeNow => 'Підписатися зараз';

  @override
  String get premiumBuyGift => 'Купити подарунок';

  @override
  String get premiumOneYearGift => 'Подарунок на 1 рік';

  @override
  String get premiumOneMonthGift => 'Подарунок на 1 місяць';

  @override
  String get premiumScrollPrompt =>
      'Прокрутіть униз, щоб переглянути всі переваги Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Безкоштовно чи Plutonium';

  @override
  String get premiumFreeColumn => 'Безкоштовно';

  @override
  String get premiumGiftSectionTitle => 'Подарувати Plutonium';

  @override
  String get premiumGiftSectionDescription =>
      'Поділіться досвідом Plutonium з друзями, придбавши подарункову підписку.';

  @override
  String get premiumGiftBannerOne => 'У вас є новий подарунковий код!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Ви маєте $count нових промокодів для подарунків!';
  }

  @override
  String get premiumViewGifts => 'Переглянути подарунки';

  @override
  String get premiumReadyToUpgrade => 'Готові оновити?';

  @override
  String get premiumReadyToBuyGift => 'Готові купити подарунок?';

  @override
  String get premiumManageSubscription => 'Керувати підпискою';

  @override
  String get premiumRedeemGiftCode => 'Активувати подарунковий код';

  @override
  String get premiumGiftBadge => 'Подарунок';

  @override
  String get premiumCancelSubscriptionTitle => 'Скасувати підписку?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Ви зберігаєте свої переваги до наступної дати поновлення, а потім маєте 3-денний пільговий період, щоб повторно підписатися та зберегти історію підписок.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Скасувати підписку';

  @override
  String get premiumPurchaseHistoryTitle => 'Історія покупок';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Ваші останні рахунки-фактури. Щоб змінити спосіб оплати підписки, додайте або виберіть його в платіжному порталі та встановіть як основний.';

  @override
  String get premiumManagePaymentMethods => 'Керувати способами оплати';

  @override
  String get premiumSelfServeRefundButton => 'Повернути останню покупку';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Купуючи, ви погоджуєтеся з <terms>Умовами використання</terms> та <privacy>Політикою конфіденційності</privacy>.',
      'terms':
          'Купуючи, ви погоджуєтеся з <terms>Умовами використання</terms>.',
      'other':
          'Купуючи, ви погоджуєтеся з <privacy>Політикою конфіденційності</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Купуючи, ви погодилися з <terms>Умовами використання</terms> та <privacy>Політикою конфіденційності</privacy>.',
      'terms': 'Купуючи, ви погодилися з <terms>Умовами використання</terms>.',
      'other':
          'Купуючи, ви погодилися з <privacy>Політикою конфіденційності</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Умови використання</terms> та <privacy>Політика конфіденційності</privacy>',
      'terms': '<terms>Умови використання</terms>',
      'other': '<privacy>Політика конфіденційності</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Активно до $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Скасування';

  @override
  String premiumCancelsOn(String date) {
    return 'Скасування відбудеться $date. Привілеї залишатимуться активними до цього часу.';
  }

  @override
  String get premiumReactivateSubscription => 'Поновити';

  @override
  String premiumGiftedUntil(String date) {
    return 'Подаровано до $date. Автоматично не поновлюється.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Ваш подарунковий час закінчився. Підпишіться, щоб продовжити Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'З вас буде стягнуто плату зараз. Ваш залишок подарункового часу буде додано після платного періоду, тому він не буде втрачений.';

  @override
  String get premiumComparisonFeatureColumn => 'Функція';

  @override
  String get premiumDisclaimerRefund =>
      'Самостійне повернення коштів доступне протягом 3 днів після оплати, раз на 30 днів. Повернення коштів за підписку скасовує її. Покупці з ЄС/ЄЕЗ відмовляються від 14-денного права на відмову під час оформлення замовлення, щоб отримати негайний доступ до контенту. Використовуйте кнопку повернення коштів у застосунку замість відкликання платежу. Відкликання платежу може назавжди обмежити ваш обліковий запис. Stripe безпечно обробляє платежі. Ми ніколи не бачимо повного номера вашої картки.';

  @override
  String get premiumTermsOfService => 'Умови використання';

  @override
  String get premiumPrivacyPolicy => 'Політика конфіденційності';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Не вдалося розпочати оформлення замовлення';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Під час оформлення замовлення сталася помилка. Спробуйте ще раз за мить.';

  @override
  String get premiumPlanUnavailable =>
      'Цей тарифний план недоступний. Зверніться до служби підтримки.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Цей тарифний план недоступний. Зверніться до адміністраторів цього екземпляра.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Ціни в цій версії застосунку трохи вищі, тому що $percent від кожного платежу йдуть на витрати на його поширення.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Завершити оплату';

  @override
  String get premiumCompletePaymentBody =>
      'Ви переходите до Stripe для завершення оплати. Поверніться до Fluxer після завершення.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Виберіть спосіб оплати';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Сплачуйте автоматично через Pix, щоб авторизувати регулярні платежі безпосередньо з вашого бразильського банку. Або виберіть \"Використати картку\", щоб ввести дані кредитної картки на наступному екрані Stripe.';

  @override
  String get premiumUsePix => 'Використовуйте Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Сплатіть через UPI, щоб налаштувати e-договір відповідно до вимог RBI з вашого індійського банку. Або виберіть «Використати картку», щоб ввести дані кредитної картки на наступному екрані Stripe.';

  @override
  String get premiumUseUpi => 'Використовуйте UPI';

  @override
  String get premiumUseCard => 'Використати картку';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Не вдалося відкрити платіжний портал';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Під час відкриття платіжного порталу сталася помилка. Спробуйте ще раз за мить.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Ви вже Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary вже надає постійний доступ, тому регулярна підписка не потрібна. Ви й надалі можете купувати подарунки для інших.';

  @override
  String get premiumExistingSubscriptionTitle => 'Підписка вже існує';

  @override
  String get premiumExistingSubscriptionBody =>
      'Ми знайшли наявну підписку Fluxer Plutonium для цього облікового запису. Керуйте нею в захищеному платіжному порталі, щоб оновити платіжні дані або перевірити статус поновлення. Якщо ви щойно оплатили, зачекайте хвилину та знову відкрийте цю сторінку.';

  @override
  String get premiumPurchasesDisabledTitle => 'Покупки недоступні';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Покупки для цього облікового запису вимкнено. Зверніться до $supportEmail, якщо це виглядає неправильно.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Покупки для цього облікового запису вимкнено. Зверніться до адміністраторів цього екземпляра, якщо це виглядає неправильно.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Активуйте свій обліковий запис, щоб придбати Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Щоб придбати Fluxer Plutonium, вам потрібно підтвердити свою електронну пошту.';

  @override
  String get premiumPerkCommunities => 'Спільноти';

  @override
  String get premiumPerkMessageCharacterLimit =>
      'Обмеження на кількість символів у повідомленні';

  @override
  String get premiumPerkBookmarkedMessages => 'Збережені повідомлення';

  @override
  String get premiumPerkFileUploadSize => 'Розмір файлу для завантаження';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Використовувати анімовані емоджі';

  @override
  String get premiumPerkVideoQuality => 'Якість відео';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Анімовані аватари та банери профілю';

  @override
  String get premiumPerkEarlyAccess => 'Ранній доступ до нових функцій';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30 к/с';

  @override
  String get premiumPerkVideoQualityStock => 'До 4K/60 кадр/с';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly або $yearly';
  }

  @override
  String get storePlutoniumMonthSuffix => '/міс.';

  @override
  String get storePlutoniumYearSuffix => '/рік';

  @override
  String get storePlutoniumPriceOr => 'або';

  @override
  String get storePlutoniumEmojiTitle => 'Ваші емоджі всюди';

  @override
  String get storePlutoniumEmojiBody =>
      'Додавайте власні емоджі та стікери з будь-яких спільнот до кожного чату та спільноти, в яких ви перебуваєте.';

  @override
  String get storePlutoniumProfileTitle => 'Профіль, що виділяється';

  @override
  String get storePlutoniumProfileBody =>
      'Отримайте анімований аватар і банер, значок підписника, бажаний чотиризначний тег після імені користувача*, а також окремий профіль для кожної спільноти.';

  @override
  String get storePlutoniumFilesTitle => 'Надсилайте файли розміром до 500 МБ';

  @override
  String get storePlutoniumFilesBody =>
      'Діліться повнометражними відео та великими файлами без попереднього стиснення. Безкоштовні облікові записи можуть надсилати до 25 МБ.';

  @override
  String get storePlutoniumStreamTitle => 'Транслюйте у 4K при 60 FPS';

  @override
  String get storePlutoniumStreamBody =>
      'Транслюйте екран або камеру у якості до 4K при 60 кадрах на секунду. Безкоштовні облікові записи транслюють у якості до 720p при 30.';

  @override
  String get storePlutoniumStreamTitleIos => 'Транслюйте у вищій якості';

  @override
  String get storePlutoniumStreamBodyIos =>
      'Транслюйте екран або камеру в якості до 1080p при 60 кадрах на секунду в застосунку та до 4K при 60 у застосунку для комп\'ютера. Безкоштовні облікові записи транслюють у якості до 720p при 30.';

  @override
  String get storePlutoniumManageHeading => 'Ваша підписка';

  @override
  String get storePlutoniumCompareTitle =>
      'Порівняйте безкоштовний план і Plutonium';

  @override
  String get storePlutoniumCompareMobileNote =>
      'Не всі ці функції доступні в мобільному застосунку. Деякі з них доступні лише на комп’ютері.';

  @override
  String get storePlutoniumNotAvailable => 'Недоступно';

  @override
  String get storePlutoniumAvailable => 'Доступно';

  @override
  String get storePlutoniumCompareTag =>
      'Виберіть 4-значне число після вашого імені користувача*';

  @override
  String get storePlutoniumCompareProfile =>
      'Окремий профіль для кожної спільноти';

  @override
  String get storePlutoniumCompareBadge => 'Значок підписника у вашому профілі';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Фони відеодзвінків, які можна зберегти';

  @override
  String get storePlutoniumCompareCommunities =>
      'Спільноти, до яких ви можете приєднатися';

  @override
  String get storePlutoniumCompareCharacters => 'Символи в одному повідомленні';

  @override
  String get storePlutoniumCompareBookmarks =>
      'Повідомлення, які можна додати до закладок';

  @override
  String get storePlutoniumCompareUpload =>
      'Найбільший файл, який ви можете завантажити';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Медіафайли, які можна зберегти на потім';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Використовуйте анімовані емоджі в повідомленнях';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Використовуйте власні емоджі та стікери в будь-якій спільноті';

  @override
  String get storePlutoniumCompareVideo =>
      'Якість відеодзвінків і демонстрації екрана';

  @override
  String get storePlutoniumCompareAvatar => 'Анімований аватар і банер профілю';

  @override
  String get storePlutoniumCompareEarlyAccess =>
      'Ранній доступ до нових функцій';

  @override
  String get storePlutoniumCompareThemes => 'Власні теми для програми';

  @override
  String get storePlutoniumVideoFree => 'До 720p зі швидкістю 30 кадрів/сек';

  @override
  String get storePlutoniumVideoPlutonium => 'До 4K зі швидкістю 60 кадрів/сек';

  @override
  String get storePlutoniumVideoPlutoniumIos =>
      'До 1080p при 60 FPS у застосунку, до 4K при 60 FPS на комп\'ютері';

  @override
  String get storePlutoniumTagFootnote =>
      'Ви можете вибрати лише той тег, якого ще не має інший користувач із таким самим ім\'ям. Імена користувачів не чутливі до регістру, тому Mina#4821 і mina#4821 вважаються однаковими. Тег #0000 зарезервовано для учасників Fluxer Visionary.';

  @override
  String get storePlutoniumTagFootnoteIos =>
      'Ви можете вибрати лише той тег, якого ще не має інший користувач із таким самим ім\'ям. Імена користувачів не чутливі до регістру, тому Mina#4821 і mina#4821 вважаються однаковими.';

  @override
  String get storePlutoniumLearnVisionary => 'Дізнайтеся більше про Visionary.';

  @override
  String get storePlutoniumDonatePrompt =>
      'Хочете просто підтримати розробку Fluxer з відкритим кодом? ';

  @override
  String get storePlutoniumDonateLink => 'Зробити пожертву.';

  @override
  String get storePlutoniumHighlightsLead =>
      'Підписка фінансує Fluxer і розблоковує';

  @override
  String get storePlutoniumHighlightEmoji =>
      'Власні емоджі та стікери в будь-якому чаті';

  @override
  String get storePlutoniumHighlightProfile =>
      'Анімований профіль, значок і вибраний 4-значний номер';

  @override
  String get storePlutoniumHighlightFiles => 'Завантаження до 500 МБ';

  @override
  String get storePlutoniumHighlightMessages =>
      'Надсилайте повідомлення до 4000 символів';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Окремий профіль для кожної спільноти';

  @override
  String get storePlutoniumHighlightsMore => 'І багато іншого';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Автоматично поновлюється через Google Play, доки ви не скасуєте підписку.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Автоматично поновлюється через App Store, доки ви не скасуєте підписку.';

  @override
  String get storePlutoniumAppleEula =>
      'Стандартні умови використання Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Відновити покупки';

  @override
  String get storePlutoniumRestoreDone => 'Вашу підписку Plutonium відновлено.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Для цього Apple Account немає підписки Plutonium, яку можна відновити.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Не вдалося відновити покупки. Спробуйте ще раз за мить.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'У вас уже є підписка Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account на цьому пристрої вже оплачує Plutonium для іншого облікового запису Fluxer.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium не додано';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store підтвердив вашу покупку, але Plutonium не вдалося додати до цього облікового запису. Торкніться «Відновити покупки», щоб спробувати ще раз, або зверніться до служби підтримки, якщо це не допоможе.';

  @override
  String storePlutoniumSavePercent(int percent) {
    return 'Заощадьте $percent%';
  }

  @override
  String get storePlutoniumWaiting =>
      'Покупку отримано. Plutonium з’явиться тут, щойно його буде активовано.';

  @override
  String get storePlutoniumApprovalPending =>
      'Ваша покупка очікує схвалення. Plutonium буде додано до вашого облікового запису, щойно її схвалять.';

  @override
  String get storePlutoniumLoadFailed =>
      'Не вдалося завантажити плани Plutonium. Перевірте з\'єднання та спробуйте ще раз.';

  @override
  String get storePlutoniumRetry => 'Спробувати ще раз';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary вже включає постійний доступ, тому регулярна підписка не потрібна.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Панель конфіденційності';

  @override
  String get userSettingsNavAuthorizedApps => 'Авторизовані застосунки';

  @override
  String get userSettingsNavBlockedUsers => 'Заблоковані користувачі';

  @override
  String get userSettingsNavLinkedDevices => 'Підключені пристрої';

  @override
  String get userSettingsNavConnections => 'Підключення';

  @override
  String get userSettingsNavLookAndFeel => 'Вигляд';

  @override
  String get userSettingsNavAccessibility => 'Доступність';

  @override
  String get userSettingsNavChat => 'Чат';

  @override
  String get userSettingsNavAudioAndVideo => 'Аудіо та відео';

  @override
  String get userSettingsNavShortcuts => 'Комбінації клавіш';

  @override
  String get audioAndVideoAudioSectionTitle => 'Аудіо';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Налаштуйте мікрофон, динаміки та обробку голосу.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Відео';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Налаштуйте якість камери та демонстрації екрана.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Поведінка під час виклику';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Керуйте запитами на підтвердження під час голосових та відеодзвінків.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Пристрій введення';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Пристрій виведення';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'Типово';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Використовувати динамік';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Коли вимкнено, аудіо відтворюється через розмовний динамік або підключені навушники.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Гучність вхідного сигналу';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Гучність виводу';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Обробка голосу';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Чіткий голос';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Рекомендовано. Очищає звук мікрофона для чіткої мови.';

  @override
  String get audioAndVideoDirectInputLabel => 'Прямий вхід';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Надсилає ваш звук без змін. Найкраще, якщо ви використовуєте зовнішні аудіопрограми.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Власні';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Налаштуйте кожну опцію самостійно: приглушення шуму, ехокомпенсація та підсилення.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Приглушення шуму';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Немає';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Придушення відлуння';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Автоматичне регулювання підсилення';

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
  String get audioAndVideoMicTestSectionTitle => 'Тест мікрофона';

  @override
  String get audioAndVideoMicTestStartLabel => 'Почати перевірку мікрофона';

  @override
  String get audioAndVideoMicTestStopLabel => 'Зупинити перевірку мікрофона';

  @override
  String get audioAndVideoCameraLabel => 'Камера';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Віддзеркалити камеру';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Якість камери';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Якість демонстрації екрана';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Частота кадрів';

  @override
  String get audioAndVideoFrameRate15Label => '15 кадр/с';

  @override
  String get audioAndVideoFrameRate30Label => '30 кадр/с';

  @override
  String get audioAndVideoFrameRate60Label => '60 кадрів/с';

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
      'Не питати, коли приховую свою камеру';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Не питати під час приховування мого екрана';

  @override
  String get userSettingsNavNotifications => 'Сповіщення';

  @override
  String get notificationsGeneralSectionTitle => 'Загальні';

  @override
  String get notificationsEnableNotificationsLabel => 'Увімкнути сповіщення';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Отримуйте сповіщення про нові повідомлення. Можливо, вам доведеться дозволити сповіщення для $productName у налаштуваннях пристрою. Щоб керувати сповіщеннями для окремих каналів/спільнот, відкрийте налаштування сповіщень у меню спільноти.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Увімкнути сповіщення на комп\'ютері';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Використовує центр сповіщень ОС. Щоб налаштувати сповіщення для окремих каналів/спільнот, клацніть правою кнопкою миші на іконці спільноти та відкрийте налаштування сповіщень.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Час неактивності для push-сповіщень';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName не надсилає push-сповіщення на ваші мобільні пристрої, коли ви за комп’ютером. Виберіть, скільки часу ви маєте бути неактивними на комп’ютері, перш ніж почнете отримувати push-сповіщення.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute хвилина';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes хв';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Налаштування згадок';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Налаштування згадок у відповідях';

  @override
  String get notificationsMentionNoPreferenceName => 'Не має значення';

  @override
  String get notificationsMentionNoPreferenceDescription =>
      'Враховувати намір відправника, без попередження, коли він вмикає згадку @';

  @override
  String get notificationsMentionPreferMentionName => 'Зі згадкою @';

  @override
  String get notificationsMentionPreferMentionDescription =>
      'За замовчуванням відповіді міститимуть згадку @, а відправник отримає попередження, якщо він її вимкне';

  @override
  String get notificationsMentionPreferNoMentionName => 'Без згадки @';

  @override
  String get notificationsMentionPreferNoMentionDescription =>
      'За замовчуванням відповіді не міститимуть згадки @, а відправник отримає попередження, якщо він її ввімкне';

  @override
  String get notificationsTtsSectionTitle => 'Озвучення сповіщень';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Увімкнути відтворення мовлення /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Дозволити /tts читати ваші повідомлення вголос. Вимкнення цієї функції залишить ці команди як звичайний текст.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Налаштуйте швидкість відтворення в ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Доступність';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Автоматичне озвучування повідомлень';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Перетворює вхідний вміст на мовлення, незалежно від того, чи надійшов він з /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Усі канали';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Озвучувати кожне вхідне повідомлення, незалежно від того, який канал відкрито.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Лише активний канал';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Озвучує лише канал, який ви переглядаєте. Озвучення слідує за вами між каналами.';

  @override
  String get notificationsTtsModeNeverName => 'Не озвучувати автоматично';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Нічого не озвучує, доки хтось не запустить /tts вручну.';

  @override
  String get notificationsTtsModeAriaLabel => 'Озвучувати всі повідомлення';

  @override
  String get notificationsSoundsSectionTitle => 'Звуки';

  @override
  String get notificationsMasterVolumeLabel => 'Загальна гучність';

  @override
  String get notificationsMasterVolumeDescription =>
      'Встановлює рівень для кожного звукового ефекту. Перевизначення для окремих звуків не враховують це.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Скинути гучність до стандартної';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Вимкнути всі звуки сповіщень';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Ваші наявні налаштування звуків сповіщень буде збережено.';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Показати більше звукових ефектів';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Показати менше звукових ефектів';

  @override
  String get notificationsPreviewSound => 'Попередній перегляд звуку';

  @override
  String get notificationsPerSoundVolumeTitle => 'Гучність для кожного звуку';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Установіть власну гучність для окремих звуків. Звуки без перевизначення використовують загальну гучність.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Активні налаштування гучності для користувацьких звуків: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'За основними • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Скинути $label до загальної гучності';
  }

  @override
  String get notificationsResetAllOverrides => 'Скинути всі перевизначення';

  @override
  String notificationsMuteSound(String label) {
    return 'Вимкнути звук для $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Увімкнути звук для $label';
  }

  @override
  String get notificationsSoundMessage =>
      'Сповіщення про повідомлення спільноти';

  @override
  String get notificationsSoundDirectMessage =>
      'Сповіщення про особисті повідомлення';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Сповіщення про повідомлення поточного каналу';

  @override
  String get notificationsSoundMute => 'Вимкнення мікрофона';

  @override
  String get notificationsSoundUnmute => 'Увімкнення мікрофона';

  @override
  String get notificationsSoundDeaf => 'Вимкнення звуку в голосовому чаті';

  @override
  String get notificationsSoundUndeaf => 'Увімкнення звуку в голосовому чаті';

  @override
  String get notificationsSoundUserJoin => 'Користувач приєднується до каналу';

  @override
  String get notificationsSoundUserLeave => 'Користувач залишає канал';

  @override
  String get notificationsSoundUserMove => 'Користувач перемістив канал';

  @override
  String get notificationsSoundViewerJoin =>
      'Глядач приєднується до трансляції';

  @override
  String get notificationsSoundViewerLeave => 'Глядач залишає трансляцію';

  @override
  String get notificationsSoundVoiceDisconnect =>
      'Голосове з\'єднання розірвано';

  @override
  String get notificationsSoundIncomingRing => 'Вхідний дзвінок';

  @override
  String get notificationsSoundCameraOn => 'Камера ввімкнена';

  @override
  String get notificationsSoundCameraOff => 'Камера вимкнена';

  @override
  String get notificationsSoundScreenShareStart =>
      'Початок демонстрації екрана';

  @override
  String get notificationsSoundScreenShareStop => 'Зупинка демонстрації екрана';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Не вдалося оновити тайм-аут push-сповіщень. Спробуйте ще раз.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Не вдалося оновити налаштування згадок. Спробуйте ще раз.';

  @override
  String get notificationsPermissionDeniedTitle => 'Сповіщення заблоковано';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Не вдалося ввімкнути сповіщення. Щоб продовжити, надайте дозвіл на сповіщення.';

  @override
  String get notificationsPushDeliveryProviderLabel =>
      'Постачальник push-сповіщень';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Дистриб\'ютор';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Не вибрано';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Виберіть дистриб\'ютора';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Змінити дистриб\'ютора push-сповіщень';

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
  String get notificationsPushDeliveryRelayLabel => 'Ретранслятор Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Використовується';

  @override
  String get notificationsPushDeliveryRelayOff => 'Вимкнено';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Не використовується';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Ретранслятор push-сповіщень';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider доставляє push-сповіщення лише через власну службу, тож сповіщення для цього пристрою йдуть через ретранслятор Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Використовувати push-ретранслятор Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Якщо вимкнути, реєстрацію push для цього пристрою буде видалено, і він перестане отримувати сповіщення.';

  @override
  String get pushRelayConsentTitle => 'Ретранслятор push-сповіщень';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider доставляє push-сповіщення лише через власну службу, тож сповіщення для цього пристрою йдуть через ретранслятор Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Прийміть ';

  @override
  String get pushRelayConsentNoticeLink =>
      'повідомлення про конфіденційність push-ретранслятора';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ', щоб увімкнути push-сповіщення на цьому пристрої. Прийняти потрібно один раз для кожного пристрою.';

  @override
  String get pushRelayConsentAgree => 'Прийняти та продовжити';

  @override
  String get pushRelayConsentDecline => 'Не зараз';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Мова та час';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Мова інтерфейсу';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Виберіть мову, яка використовуватиметься в усьому додатку';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Формат часу';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Виберіть, як відображатиметься час у застосунку';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Вибір формату часу';

  @override
  String get languageAndTimeTimeFormatAuto => 'Автоматично';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-годинний';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-годинний';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Формат часу мови застосунку: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Формат часу системи: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Використовувати регіональні налаштування системи для формату часу';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Не вдалося оновити формат часу';

  @override
  String get userSettingsNavDefaultApps => 'Програми за замовчуванням';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Веб-браузер';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Виберіть браузер, який відкриватиметься за натисканням на посилання.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Якщо для сайту встановлено програму, посилання відкриватимуться спочатку в ній.';

  @override
  String get defaultAppsWebBrowserInApp => 'У браузері програми';

  @override
  String get defaultAppsWebBrowserExternal => 'Зовнішній браузер';

  @override
  String get userSettingsNavAppIcon => 'Іконка програми';

  @override
  String get appIconSectionTitle => 'Іконка програми';

  @override
  String get appIconSectionDescription =>
      'Виберіть, яка іконка відображатиметься на вашому головному екрані.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Виберіть, яка іконка відображатиметься на головному екрані. Зміна іконки перезапускає застосунок.';

  @override
  String get appIconAndroidChangeTitle => 'Змінити іконку застосунку?';

  @override
  String appIconAndroidChangeDescription(String productName) {
    return '$productName will restart to apply the new home screen icon.';
  }

  @override
  String get appIconAndroidChangeConfirm => 'Змінити іконку';

  @override
  String get appIconOptionDefault => 'За замовчуванням';

  @override
  String get appIconOptionStarfield => 'Зоряне поле';

  @override
  String get appIconOptionSweden => 'Швеція';

  @override
  String get appIconOptionGreyscale => 'Відтінки сірого';

  @override
  String get appIconOptionRainbow => 'Веселка';

  @override
  String get appIconOptionWaves => 'Хвилі';

  @override
  String get appIconOptionChromaticAberration => 'Хроматична аберація';

  @override
  String get appIconOptionDefaultBrutalist => 'Бруталізм';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Бруталізм у відтінках сірого';

  @override
  String get appIconUnsupported =>
      'Зміна іконки програми недоступна на цьому пристрої.';

  @override
  String get userSettingsNavAdvanced => 'Додатково';

  @override
  String get advancedPerformanceReportingTitle => 'Звіти про продуктивність';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Share crash and performance data to help fix bugs in this app. This is off by default.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Надсилати звіти про збої та продуктивність';

  @override
  String get advancedCrashReportingDescription =>
      'Reports go to the error tracker this build was set up with, even when you\'re signed in to another instance. They\'re linked to a random ID for this install and don\'t include your account ID, instance names or message content.';

  @override
  String get observabilityReportingConsentTitle => 'Допоможіть виправити збої';

  @override
  String get observabilityReportingConsentSubtitle =>
      'The app closed unexpectedly. Sending a crash report helps us find and fix the problem faster.';

  @override
  String get observabilityReportingConsentBody =>
      'Reports include crash logs, errors, performance data, network request timings and the screens and taps that led up to a problem, linked to a random ID for this install. They never include message content, and they go only to the error tracker this build was set up with. You can turn this off at any time.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Щоб увімкнути пізніше, відкрийте Налаштування → Розширені → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Надсилати звіти про збої';

  @override
  String get observabilityReportingConsentDecline => 'Більше не питати';

  @override
  String get observabilityReportingConsentNotNow => 'Не зараз';

  @override
  String get advancedSettingsConfigure => 'Налаштувати';

  @override
  String get advancedSettingsCategoryPrivacy => 'Приватність';

  @override
  String get advancedSettingsCategoryAppearance => 'Зовнішній вигляд';

  @override
  String get advancedSettingsCategoryAccessibility => 'Доступність';

  @override
  String get advancedSettingsCategoryChat => 'Чат';

  @override
  String get advancedSettingsCategoryMedia => 'Медіа';

  @override
  String get advancedSettingsCategoryVoice => 'Голосовий';

  @override
  String get advancedSettingsCategoryDeveloper => 'Розробник';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Увімкнути виділення тексту';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Дозволити виділення тексту в застосунку';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Увімкнути мініатюри перемотування відео';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Мініатюра або поточний кадр під час перемотування відео';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Тактильний відгук';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Вібрація під час натискань і дій. Не синхронізується між пристроями.';

  @override
  String get advancedSettingShowNekoLabel => 'Показувати Неко';

  @override
  String get advancedSettingShowNekoDescription =>
      'Кіт Неко, що ганяється за вашим курсором';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Показувати Неко у полі введення чату';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Анімація масштабування під час запуску';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Зменшувати логотип під час виходу з екрана запуску';

  @override
  String get advancedSettingSplashQuotesLabel => 'Цитати на заставці';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Показувати випадкову цитату на заставці. Не синхронізується між пристроями.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Підказки клавіатури';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Показувати комбінації клавіш у спливаючих підказках';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Увімкнути вибране';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Показувати вибране в усьому застосунку';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Поведінка під час приєднання до голосового каналу';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Підтвердження або подвійне клацання для приєднання до голосового каналу спільноти';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Вимагати подвійне натискання для приєднання до голосових каналів';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Запитувати підтвердження перед приєднанням до голосових каналів';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Автоматично надсилати GIF-файли після вибору';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Автоматично надсилати GIF-файли з панелі без підтвердження';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'Зберігати вибрані GIF як збережені медіа';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Виберіть, як зберігатимуться вибрані GIF';

  @override
  String get advancedSettingMediaButtonsLabel => 'Кнопки медіа';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Налаштуйте, які кнопки та індикатори відображаються на медіафайлах і у вбудованому вмісті';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Завантажувати вкладення перед надсиланням';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Завантажувати вкладення одразу після їх додавання до поля введення повідомлення';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Видаляти параметри відстеження з посилань';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Автоматично видаляти параметри відстеження з URL-адрес у повідомленнях, які ви надсилаєте';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Довіряти всім зовнішнім посиланням';

  @override
  String get advancedSettingSearchEnginesLabel => 'Пошукові системи';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Налаштуйте пошукові системи, які використовуються для пошуку виділеного тексту';

  @override
  String get advancedSettingTranslatorsLabel => 'Перекладачі';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Налаштуйте постачальників перекладу, які використовуються для виділеного тексту';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Зворотний пошук зображень';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Постачальники зворотного пошуку зображень';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Панель дій з повідомленнями';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Налаштуйте панель дій, що з\'являється при наведенні на повідомлення';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Автозавершення виразів';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Виберіть, що відображатиметься під час введення двокрапки в полі для введення повідомлення';

  @override
  String get advancedSettingInputButtonsLabel => 'Кнопки введення повідомлень';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Виберіть, які кнопки відображатимуться в полі введення повідомлень';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Прокручувати донизу під час надсилання повідомлення';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Оберіть, як чат прокручується після надсилання повідомлення';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Пропускати підтвердження «Позначити всі як прочитані»';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Позначати всі непрочитані канали у вхідних як прочитані одразу, без запиту підтвердження';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Приховувати канали з вимкненими сповіщеннями за замовчуванням';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Не показувати канали з вимкненими сповіщеннями в бічних панелях спільнот';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Показувати індикатор GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Показувати індикатор закінчення терміну дії вкладення';

  @override
  String get advancedSettingShowMediaDeleteLabel =>
      'Показувати кнопку видалення';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Показувати кнопку завантаження';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Показувати кнопку додавання до вибраного';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Показувати кнопку приховування вбудованого вмісту';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Показувати панель дій з повідомленнями';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Показувати лише кнопку \"Більше\"';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Показувати швидкі реакції';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Увімкнути Shift для розгортання';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Показувати стандартні емоджі в автозаповненні виразів';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Показувати власні емоджі в автозаповненні виразів';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Показувати стікери в автозаповненні виразів';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Показувати збережені медіа в автозаповненні виразів';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Показувати кнопку GIF';

  @override
  String get advancedSettingShowMediaButtonLabel => 'Показувати кнопку медіа';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Показувати кнопку стікерів';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Показувати кнопку емоджі';

  @override
  String get advancedSettingShowSendButtonLabel =>
      'Показувати кнопку надсилання';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Показувати сповіщення про нові пристрої';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Запитувати про нові аудіопристрої';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Керування гучністю підключення';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Показувати повзунки гучності учасників для кожного пристрою в голосових меню';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Поведінка попереднього перегляду демонстрації екрана';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Поведінка попереднього перегляду, спливаючого вікна та мініатюр трансляції';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Кодек для демонстрації екрана';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Відеокодек для демонстрації екрана';

  @override
  String get advancedSettingScreenShareCodecAuto =>
      'Автоматично (рекомендовано)';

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
      'Призупиняти попередній перегляд моєї демонстрації екрана у фоновому режимі';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Приховати мініатюру попереднього перегляду моєї трансляції';

  @override
  String get advancedSettingDeveloperModeLabel => 'Увімкнути режим розробника';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Увімкнути режим розробника';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Пошукова система за замовчуванням';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Виберіть пошукову систему, яка використовуватиметься за замовчуванням під час пошуку виділеного тексту.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Вбудовані пошукові системи';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Увімкніть або вимкніть вбудовані пошукові системи. Увімкнені системи з\'являються в контекстному меню повідомлення, коли виділено текст.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Власні пошукові системи';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Додайте власні пошукові системи з кастомним шаблоном URL. Використовуйте \'$query\' як заповнювач для тексту пошуку.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Додати пошукову систему';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Увімкніть принаймні одну пошукову систему нижче.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Видалити пошукову систему';

  @override
  String get advancedSettingDefaultTranslatorLabel =>
      'Перекладач за замовчуванням';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Виберіть перекладач, який використовуватиметься за замовчуванням для перекладу виділеного тексту.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Вбудовані перекладачі';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Увімкніть або вимкніть вбудовані перекладачі. Увімкнені перекладачі з\'являються в контекстному меню повідомлення, коли виділено текст.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Власні перекладачі';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Додайте власні перекладачі за допомогою шаблону власної URL-адреси. Використовуйте \'$query\' як заповнювач для тексту, який потрібно перекласти.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Додати перекладач';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Увімкніть принаймні один перекладач нижче.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Видалити перекладач';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Зворотний пошук зображень за замовчуванням';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Виберіть сервіс зворотного пошуку зображень, який використовуватиметься за замовчуванням під час пошуку зображення.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Вбудований зворотний пошук зображень';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Увімкніть або вимкніть вбудовані сервіси зворотного пошуку зображень. Увімкнені сервіси з\'являються в параметрах зображень.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Власний зворотний пошук зображень';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Додайте власні пошукові системи для зворотного пошуку зображень із шаблоном URL. Використовуйте \'$url\' як заповнювач для URL зображення.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Додати зворотний пошук зображень';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Шукати в $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Перекласти в $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Увімкніть принаймні один сервіс зворотного пошуку зображень нижче.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Видалити зворотний пошук зображень';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Додати пошукову систему';

  @override
  String get advancedSettingEditSearchEngineTitle =>
      'Редагувати пошукову систему';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Додати постачальника перекладу';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Редагувати постачальника перекладу';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Додати пошукову систему для зворотного пошуку зображень';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Редагувати пошукову систему для зворотного пошуку зображень';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Назва';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Шаблон URL-адреси';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Моя пошукова система';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Мій перекладач';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Мій зворотний пошук зображень';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Вставте \'$query\', де має бути текст пошуку.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Використовуйте \'$query\', де має бути вставлено текст для перекладу.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Використовуйте \'$url\', куди слід вставити URL-адресу зображення.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Введіть назву.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Шаблон URL-адреси обов\'язковий.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Шаблон URL має містити плейсхолдер \"$query\".';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Шаблон URL має містити плейсхолдер \"$url\".';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Шаблон URL-адреси має бути дійсною URL-адресою.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Додати';

  @override
  String get advancedSettingEditSearchProviderAction => 'Редагувати';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Видалити';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Ви впевнені, що хочете видалити $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Застосунки';

  @override
  String get userSettingsNavAppLogs => 'Журнали програми';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Політика конфіденційності застосунку Fluxer';

  @override
  String get userSettingsTitle => 'Налаштування';

  @override
  String get userSettingsCopyAppInfo => 'Копіювати відомості про застосунок';

  @override
  String get userSettingsNavDeveloperTools => 'Інструменти розробника';

  @override
  String get userSettingsNavLimitsConfig => 'Конфігурація лімітів';

  @override
  String get userSettingsNavFeatureFlags => 'Прапори функцій';

  @override
  String get userSettingsNavHelp => 'Довідка та підтримка';

  @override
  String get userSettingsNavWhatsNew => 'Що нового';

  @override
  String get userSettingsJoinFluxerLabs => 'Приєднатися до Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Залишити відгук';

  @override
  String get userSettingsNavAppLicenses => 'Ліцензії додатків';

  @override
  String get userSettingsAppLicensesDescription =>
      'Програмне забезпечення з відкритим кодом, яке використовується в цьому додатку. Цей додаток створено за допомогою Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Не вдалося завантажити ліцензії програм.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ліцензій',
      one: '$count ліцензія',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Вийти';

  @override
  String get userSettingsLogOutConfirmTitle => 'Вийти?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Ви можете ввійти знову в будь-який час.';

  @override
  String get quickSwitcherTabSearch => 'Пошук';

  @override
  String get quickSwitcherTabFriends => 'Друзі';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Шукати канали, людей або спільноти';

  @override
  String get quickSwitcherSearchFriends => 'Пошук друзів';

  @override
  String get quickSwitcherNoMatchesFound => 'Нічого не знайдено';

  @override
  String get quickSwitcherEmptyHint =>
      'Спробуйте іншу назву або використайте префікси @ / # / ! / *, щоб відфільтрувати результати.';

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
  String get quickSwitcherSectionPeople => 'Люди';

  @override
  String get quickSwitcherSectionGroupMessages => 'Групові повідомлення';

  @override
  String get quickSwitcherSectionTextChannels => 'Текстові канали';

  @override
  String get quickSwitcherSectionThreads => 'Гілки';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Голосові канали';

  @override
  String get quickSwitcherSectionCommunities => 'Спільноти';

  @override
  String get quickSwitcherSectionSettings => 'Налаштування';

  @override
  String get quickSwitcherHomeLabel => 'Головна';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Особисті повідомлення';

  @override
  String get quickSwitcherFavoritesLabel => 'Вибране';

  @override
  String get quickSwitcherUserSettingsLabel => 'Налаштування користувача';

  @override
  String get quickSwitcherNotificationsLabel => 'Сповіщення';

  @override
  String get quickSwitcherBookmarksLabel => 'Закладки';

  @override
  String get savedMessagesEmptyTitle => 'Немає закладок';

  @override
  String get savedMessagesEmptyBody =>
      'Додавайте повідомлення в закладки, щоб зберегти їх на потім.';

  @override
  String get savedMessagesEndBody => 'Тут більше нічого немає.';

  @override
  String get savedMessagesRemoveTooltip => 'Видалити із закладок';

  @override
  String get savedMessagesAddedToast => 'Додано до закладок';

  @override
  String get savedMessagesRemovedToast => 'Видалено із закладок';

  @override
  String get quickSwitcherMentionsLabel => 'Згадки';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Друзів ще немає';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Додайте друга, щоб почати.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Немає друзів, які відповідають цьому пошуку';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Спробуйте інше ім\'я.';

  @override
  String get quickSwitcherSearchAliasUser => 'Користувач';

  @override
  String get quickSwitcherSearchAliasYou => 'Ви';

  @override
  String get quickSwitcherSearchAliasDm => 'ПП';

  @override
  String get quickSwitcherSearchAliasDms => 'ПП';

  @override
  String get quickSwitcherSearchAliasMessages => 'Повідомлення';

  @override
  String get quickSwitcherSearchAliasFav => 'Вибр.';

  @override
  String get quickSwitcherSearchAliasStarred => 'Вибрані';

  @override
  String get quickSwitcherSearchAliasInbox => 'Вхідні';

  @override
  String get quickSwitcherSearchAliasSaved => 'Збережено';

  @override
  String get uiClose => 'Закрити';

  @override
  String get chatJumpToBottom => 'Перейти донизу';

  @override
  String get chatUnreadDividerNew => 'Нове';

  @override
  String get uiConfirm => 'Підтвердити';

  @override
  String get uiUnderstood => 'Зрозуміло';

  @override
  String get uiLoading => 'Завантаження';

  @override
  String get uiSearch => 'Пошук';

  @override
  String get uiStartCall => 'Почати дзвінок';

  @override
  String get uiStartVideoCall => 'Почати відеодзвінок';

  @override
  String get uiPlay => 'Відтворити';

  @override
  String get uiPause => 'Пауза';

  @override
  String get uiDownload => 'Завантажити';

  @override
  String get uiMoreActions => 'Більше дій';

  @override
  String get uiUnsavedChanges => 'Незбережені зміни';

  @override
  String get uiReset => 'Скинути';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Відкрити палітру кольорів';

  @override
  String get uiSelectPlaceholder => 'Вибрати';

  @override
  String get uiSearchPlaceholder => 'Пошук';

  @override
  String get uiNoOptionsFound => 'Опцій не знайдено';

  @override
  String get uiDismissNotification => 'Закрити сповіщення';

  @override
  String get uiColorPickerTitle => 'Вибір кольору';

  @override
  String get mentionConfirmTitle => 'Згадати всіх?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Це сповістить $count учасників. Продовжити?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Це сповістить $count учасників онлайн. Продовжити?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Це сповістить $count учасників із роллю $roleName. Продовжити?';
  }

  @override
  String get mentionConfirmButton => 'Згадати';

  @override
  String get composerEmojiUnavailable =>
      'Ви не можете використовувати цей емоджі тут.';

  @override
  String get instanceUrlLabel => 'URL екземпляра';

  @override
  String get instanceUrlPlaceholder => 'chat.example.org';

  @override
  String get instanceUrlHelper =>
      'Enter the exact address of the instance you want to use, such as chat.example.org or 203.0.113.5:8443.';

  @override
  String get resetToDefaultInstance => 'Reset to default instance';

  @override
  String get instanceConnect => 'Підключитися';

  @override
  String get instanceConnecting => 'Підключення…';

  @override
  String get instanceConnectFailed => 'Не вдалося підключитися до екземпляра';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Не вдалося підключитися до $domain. Спробуйте ще раз.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Не вдалося прочитати конфігурацію цього екземпляра. Перевірте адресу та спробуйте ще раз.';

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
      'Неможливо використати цей екземпляр';

  @override
  String get instanceCompatibilityRetry => 'Спробувати ще раз';

  @override
  String get instanceCompatibilityUpdateApp => 'Оновити застосунок';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Перевірте сторінку статусу, щоб дізнатися про оновлення.';

  @override
  String get instanceCompatibilityStatusPageLink => 'сторінка статусу';

  @override
  String get recentInstances => 'Нещодавні екземпляри';

  @override
  String removeRecentInstance(String domain) {
    return 'Видалити $domain із нещодавніх екземплярів';
  }

  @override
  String get instanceSheetTitle => 'Підключитися до екземпляра';

  @override
  String get changeInstance => 'Змінити';

  @override
  String get instanceConnectionRequired =>
      'Підключіться до екземпляра, щоб увійти';

  @override
  String get guildNavbarDirectMessages => 'Особисті повідомлення';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Знайти спільноти';

  @override
  String get discoveryExplore => 'Огляд';

  @override
  String get discoveryExplorePublicCommunities =>
      'Дослідити публічні спільноти';

  @override
  String get discoveryListingSubheading =>
      'Хочете додати свою спільноту сюди? Подайте заявку, якщо ви відповідаєте вимогам у налаштуваннях вашої спільноти > Огляд.';

  @override
  String get discoverySearchCommunities => 'Пошук спільнот';

  @override
  String get discoveryFilterByLanguage => 'Фільтрувати за мовою';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Усі мови';

  @override
  String get discoveryAllCategories => 'Усі';

  @override
  String get discoveryCategoryGaming => 'Ігри';

  @override
  String get discoveryCategoryMusic => 'Музика';

  @override
  String get discoveryCategoryEntertainment => 'Розваги';

  @override
  String get discoveryCategoryEducation => 'Освіта';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Наука й технології';

  @override
  String get discoveryCategoryContentCreator => 'Автор контенту';

  @override
  String get discoveryCategoryAnimeAndManga => 'Аніме та манґа';

  @override
  String get discoveryCategoryMoviesAndTv => 'Фільми й ТБ';

  @override
  String get discoveryCategoryOther => 'Інше';

  @override
  String get discoveryNoCommunitiesMatch => 'Спільнот не знайдено.';

  @override
  String get discoveryJoinCommunity => 'Приєднатися до спільноти';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Приєднано';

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
      other: '$countString учасників',
      one: '$countString учасник',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Без опису.';

  @override
  String get discoveryCommunities => 'Спільноти';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Не вдалося приєднатися до цієї спільноти';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Щось пішло не так. Спробуйте ще раз за мить.';

  @override
  String get discoveryJoinErrorFullTitle => 'Ця спільнота заповнена';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Ця спільнота досягла ліміту учасників, тому ви не можете приєднатися зараз.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'Ви досягли ліміту спільнот';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Ви досягли максимальної кількості спільнот. Покиньте одну та спробуйте ще раз.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Ви не можете приєднатися до цієї спільноти';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Вас заблоковано в цій спільноті.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Ця спільнота більше недоступна';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Можливо, спільноту вилучено з розділу «Огляд» або вимкнено нові приєднання. Оновіть сторінку, і ви більше її не побачите.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Ви надто поспішаєте';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Зачекайте трохи й спробуйте ще раз.';

  @override
  String get guildNavbarAddCommunity => 'Додати спільноту';

  @override
  String get guildNavbarHelp => 'Довідка';

  @override
  String get scrollIndicatorNew => 'Нове';

  @override
  String get scrollIndicatorNewMessages => 'Нові повідомлення';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Згорнути $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'вибрано';

  @override
  String get guildNavbarGuildUnread => 'непрочитані';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count згадок',
      one: '$count згадка',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'сповіщення вимкнено';

  @override
  String get authShowPassword => 'Показати пароль';

  @override
  String get authHidePassword => 'Сховати пароль';

  @override
  String get authCheckStillWorking => 'Триває обробка…';

  @override
  String get authVerificationFailed =>
      'Не вдалося завершити перевірку. Спробуйте ще раз.';

  @override
  String get chatLoadingMessages => 'Завантаження повідомлень';

  @override
  String get friendsMessageFriend => 'Повідомлення';

  @override
  String get friendsFriendActions => 'Дії з другом';

  @override
  String get friendsAcceptRequest => 'Прийняти запит на додавання в друзі';

  @override
  String get friendsDeclineRequest => 'Відхилити запит у друзі';

  @override
  String get friendsCancelRequest => 'Скасувати запит на додавання в друзі';

  @override
  String get friendsOpenInbox => 'Вхідні';

  @override
  String get friendsPageTitle => 'Мої друзі';

  @override
  String get friendsActiveNowTitle => 'Зараз активні';

  @override
  String get friendsActiveNowEmptyTitle => 'Зараз тут тихо...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Коли друзі активні в голосових каналах, їхня активність відображатиметься тут.';

  @override
  String get friendsTabOnline => 'Онлайн';

  @override
  String get friendsTabAll => 'Усі';

  @override
  String get friendsTabPending => 'Очікує';

  @override
  String get friendsTabBlocked => 'Заблоковані';

  @override
  String get friendsSearchOnline => 'Шукати друзів онлайн';

  @override
  String get friendsSearchAll => 'Пошук друзів';

  @override
  String get friendsSearchPending => 'Пошук очікуваних запитів';

  @override
  String get friendsSearchBlocked => 'Пошук заблокованих користувачів';

  @override
  String get friendsEmptySearchTitle =>
      'Немає друзів, які відповідають цьому пошуку';

  @override
  String get friendsEmptySearchBody =>
      'Спробуйте інше ім\'я або перевірте правопис.';

  @override
  String get friendsEmptyOnlineTitle => 'Немає друзів онлайн';

  @override
  String get friendsEmptyOnlineBody =>
      'Щойно вони з\'являться онлайн, ви побачите їх тут.';

  @override
  String get friendsEmptyAllTitle => 'Друзів ще немає';

  @override
  String get friendsEmptyAllBody =>
      'Там, куди ми прямуємо, нам потрібно більше друзів.';

  @override
  String get friendsEmptyPendingTitle => 'Немає очікуваних запитів';

  @override
  String get friendsEmptyPendingBody =>
      'Тут відображаються запити на додавання в друзі, які очікують на розгляд.';

  @override
  String get friendsEmptyBlockedBody => 'Ви нікого не заблокували.';

  @override
  String get friendsOutgoingStatus => 'Вихідний запит на додавання в друзі';

  @override
  String get friendsBlockedStatus => 'Заблоковано';

  @override
  String get profileRemoveFriend => 'Видалити з друзів';

  @override
  String get profileUnblockUser => 'Розблокувати користувача';

  @override
  String get profileAcceptFriendRequest =>
      'Прийняти запит на додавання в друзі';

  @override
  String get profileCancelFriendRequest =>
      'Скасувати запит на додавання в друзі';

  @override
  String get profileSendFriendRequest => 'Додати в друзі';

  @override
  String get accountOverflowMenu => 'Параметри облікового запису';

  @override
  String get navHome => 'Головна';

  @override
  String get navNotifications => 'Сповіщення';

  @override
  String get navYou => 'Ви';

  @override
  String get guildFolderSettingsTitle => 'Налаштування папки';

  @override
  String get guildFolderNameLabel => 'Назва папки';

  @override
  String get guildFolderColorLabel => 'Колір папки';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Показувати іконку, коли згорнуто';

  @override
  String get guildFolderIconLabel => 'Іконка папки';

  @override
  String get guildFolderDelete => 'Видалити папку';

  @override
  String get guildFolderIconFolder => 'Папка';

  @override
  String get guildFolderIconStar => 'Зірка';

  @override
  String get guildFolderIconHeart => 'Серце';

  @override
  String get guildFolderIconBookmark => 'Закладка';

  @override
  String get guildFolderIconGameController => 'Ігровий контролер';

  @override
  String get guildFolderIconShield => 'Щит';

  @override
  String get guildFolderIconMusicNote => 'Музична нота';

  @override
  String get guildFolderMarkAsRead => 'Позначити папку як прочитану';

  @override
  String get guildBulkMuteCommunities => 'Вимкнути сповіщення спільнот';

  @override
  String get guildBulkUnmuteCommunities => 'Увімкнути сповіщення спільнот';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Налаштування сповіщень спільноти';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Налаштування приватності спільноти';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Дозволити @everyone та @here';

  @override
  String get guildBulkAllowRoleMentions => 'Дозволити згадки ролей';

  @override
  String get guildBulkEnableMobilePush =>
      'Увімкнути push-сповіщення на мобільному';

  @override
  String get guildBulkDisableMobilePush => 'Вимкнути мобільні push-сповіщення';

  @override
  String get guildBulkAllowDirectMessages => 'Дозволити особисті повідомлення';

  @override
  String get guildBulkBlockDirectMessages => 'Блокувати особисті повідомлення';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Дозволити ботам надсилати особисті повідомлення';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Блокувати особисті повідомлення від бота';

  @override
  String get guildNavbarGroupDm => 'Груповий чат';

  @override
  String get guildNavbarCreateChannel => 'Створити канал';

  @override
  String get guildNavbarChannelType => 'Тип каналу';

  @override
  String get guildNavbarTextChannel => 'Текстовий канал';

  @override
  String get guildNavbarTextChannelDescription =>
      'Надсилайте повідомлення, зображення, GIF-файли та емоджі';

  @override
  String get guildNavbarVoiceChannel => 'Голосовий канал';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Спілкуйтеся разом голосом, відео та демонстрацією екрана';

  @override
  String get guildNavbarLinkChannel => 'Посилання на канал';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Швидкий доступ до зовнішнього вебсайту чи ресурсу';

  @override
  String get guildNavbarNameLabel => 'Назва';

  @override
  String get guildNavbarNewChannelHint => 'новий-канал';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Вибір типу каналу';

  @override
  String get guildNavbarPrivateChannel => 'Приватний канал';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Цей канал зможуть переглядати лише вибрані учасники та ролі.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Додати учасників або ролі';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Шукати учасників або ролі';

  @override
  String get guildNavbarCreateCategory => 'Створити категорію';

  @override
  String get guildNavbarNewCategoryHint => 'Нова категорія';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Запросіть друзів до $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Отримувачі потраплять до #$channelName';
  }

  @override
  String get guildNavbarSearchFriends => 'Пошук друзів';

  @override
  String get guildNavbarNoFriendsYet => 'Друзів ще немає';

  @override
  String get guildNavbarNoResults => 'Немає результатів';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Або надішліть посилання для запрошення другові:';

  @override
  String get guildNavbarInviteLink => 'Посилання-запрошення';

  @override
  String get guildNavbarCopy => 'Копіювати';

  @override
  String get guildNavbarCopied => 'Скопійовано!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Ваше посилання для запрошення закінчується через 7 днів.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Це посилання-запрошення не має терміну дії.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Ваше посилання для запрошення закінчується через $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Редагувати посилання-запрошення';

  @override
  String get guildNavbarInviteLinkSettings =>
      'Налаштування посилання-запрошення';

  @override
  String get guildNavbarExpireAfter => 'Термін дії';

  @override
  String get guildNavbarMaxUses => 'Максимальна кількість використань';

  @override
  String get guildNavbarGrantTemporaryMembership => 'Надати тимчасове членство';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Учасники будуть видалені, коли вийдуть з мережі, якщо не буде призначено роль';

  @override
  String get guildNavbarCreateNewLink => 'Створити нове посилання';

  @override
  String get guildNavbarSent => 'Надіслано';

  @override
  String get guildNavbarInvite => 'Запросити';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Вийти зі спільноти';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Ви впевнені, що хочете покинути цю спільноту? Ви більше не зможете бачити жодних повідомлень.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Вийти зі спільноти';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Видалити ваші повідомлення в цій спільноті?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Назавжди видалити кожне повідомлення, яке ви надіслали тут, у всіх каналах. Не можна скасувати.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Видалити мої повідомлення';

  @override
  String get guildNavbarDeletedYourMessages => 'Ваші повідомлення видалено';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Не вдалося видалити ваші повідомлення';

  @override
  String get guildNavbarRemoveOverride => 'Видалити перевизначення';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Вимкнено до $formattedDate';
  }

  @override
  String get channelMutedHint => 'Сповіщення вимкнено';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Доступно лише персоналу $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Запрошення в цій спільноті наразі призупинено';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Запрошення призупинено через підозру на рейд';

  @override
  String get guildNavbarDurationNever => 'ніколи';

  @override
  String get guildNavbarDuration30Minutes => '30 хвилин';

  @override
  String get guildNavbarDuration1Hour => '1 година';

  @override
  String get guildNavbarDuration6Hours => '6 годин';

  @override
  String get guildNavbarDuration12Hours => '12 годин';

  @override
  String get guildNavbarDuration1Day => '1 день';

  @override
  String get guildNavbarDuration7Days => '7 днів';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count секунд';
  }

  @override
  String get guildNavbarNever => 'Ніколи';

  @override
  String get guildNavbarNoLimit => 'Без обмежень';

  @override
  String get guildNavbarOneUse => '1 використання';

  @override
  String guildNavbarUses(int count) {
    return '$count разів';
  }

  @override
  String get guildMenuMarkAsRead => 'Позначити як прочитане';

  @override
  String get guildMenuInviteMembers => 'Запросити учасників';

  @override
  String get guildMenuCommunitySettings => 'Налаштування спільноти';

  @override
  String get guildMenuEditCommunityProfile => 'Редагувати профіль спільноти';

  @override
  String get guildMenuUnmuteCommunity => 'Увімкнути сповіщення спільноти';

  @override
  String get guildMenuMuteCommunity => 'Вимкнути сповіщення спільноти';

  @override
  String get guildMenuHideMutedChannels =>
      'Приховати канали з вимкненими сповіщеннями';

  @override
  String get guildMenuDebugCommunity => 'Налагодження спільноти';

  @override
  String get guildMenuCopyCommunityId => 'Копіювати ID спільноти';

  @override
  String get guildMenuReportCommunity => 'Поскаржитися на спільноту';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'До $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Загальні';

  @override
  String get guildMenuSettingsRoles => 'Ролі та дозволи';

  @override
  String get guildMenuSettingsEmoji => 'Емоджі';

  @override
  String get guildMenuSettingsStickers => 'Стікери';

  @override
  String get guildMenuSettingsSafetyModeration => 'Безпека та модерація';

  @override
  String get guildMenuSettingsActivityLog => 'Журнал дій';

  @override
  String get guildMenuSettingsWebhooks => 'Вебхуки';

  @override
  String get guildMenuSettingsDiscovery => 'Огляд';

  @override
  String get guildMenuSettingsMembers => 'Учасники';

  @override
  String get guildMenuSettingsInviteLinks => 'Запрошення';

  @override
  String get guildMenuSettingsBans => 'Блокування';

  @override
  String get guildMenuSettingsChannels => 'Канали';

  @override
  String get guildSettingsNoPermission =>
      'У вас немає дозволу переглядати цю вкладку налаштувань.';

  @override
  String get guildSettingsOverviewIconTitle => 'Іконка';

  @override
  String get guildSettingsOverviewBannerTitle => 'Банер';

  @override
  String get guildSettingsOverviewNameTitle => 'Назва';

  @override
  String get guildSettingsOverviewNameHint => 'Моя чудова спільнота';

  @override
  String get guildSettingsCreateRole => 'Створити роль';

  @override
  String get guildSettingsRolesListTitle => 'Ролі';

  @override
  String get guildSettingsRolesNewRole => 'Нова роль';

  @override
  String get guildSettingsRolesDeleteRole => 'Видалити роль';

  @override
  String get guildSettingsRolesBackToRoles => 'Назад до ролей';

  @override
  String get guildSettingsBackToSettings => 'Назад до налаштувань';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Редагувати \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Налаштуйте параметри та дозволи ролі';

  @override
  String get guildSettingsRolesDisplaySection => 'Відображення';

  @override
  String get guildSettingsRolesRoleName => 'Назва ролі';

  @override
  String get guildSettingsRolesRoleColor => 'Колір ролі';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Введіть колір (hex, rgb(), hsl() або назву) або скористайтеся палітрою.';

  @override
  String get guildSettingsRolesShowSeparately => 'Показувати цю роль окремо';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Показує учасників із цією роллю в окремому розділі списку учасників.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Дозволити згадки для цієї ролі';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Учасники з дозволом \"$permission\" завжди зможуть згадувати ролі, незалежно від цього налаштування.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Іконка ролі';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Завантажте зображення або виберіть емоджі. Біля імені учасника показується іконка його найвищої ролі, яка має іконку.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Щонайменше $minimumSize, до $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Завантажити іконку ролі';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Поточна іконка ролі, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Поточна іконка ролі, завантажене зображення';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Вибрати емоджі';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Завантажити зображення';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Видалити іконку';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Анімовані іконки не підтримуються. Використовуйте статичне зображення.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Цей тип файлу не підтримується. Підтримувані типи: $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Не вдалося завантажити це зображення. Спробуйте інше.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Так виглядають повідомлення';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Іконка ролі, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Обрізати іконку ролі';

  @override
  String get roleIconCropSave => 'Зберегти іконку';

  @override
  String get roleIconCropSkip => 'Пропустити обрізання';

  @override
  String get roleIconCropFailed =>
      'Не вдалося обрізати іконку. Спробуйте ще раз.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Перетягніть, щоб змінити положення іконки ролі, та скористайтеся коліщатком прокрутки або жестом зведення/розведення пальців для масштабування. Рекомендований мінімальний розмір: $minimumWidth×$minimumHeight пікселів.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Використовуйте цю кнопку, щоб швидко очистити всі дозволи.';

  @override
  String get guildSettingsRolesClearPermissions => 'Очистити дозволи';

  @override
  String get guildSettingsRolesPermissionsSection => 'Дозволи';

  @override
  String get guildSettingsRolesSearchPermissions => 'Пошук дозволів';

  @override
  String get guildSettingsRolesDenseLayout => 'Щільний макет';

  @override
  String get guildSettingsRolesComfyLayout => 'Зручний вигляд';

  @override
  String get guildSettingsRolesSingleColumn => 'Один стовпець';

  @override
  String get guildSettingsRolesTwoColumns => 'Два стовпці';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Дозволів не знайдено';

  @override
  String get guildSettingsRolesHoistOrder => 'Порядок відображення';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Скинути до типового';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Перетягуйте ролі, щоб змінити порядок їх відображення у списку учасників.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Немає піднятих ролей. Увімкніть «Показувати цю роль окремо» для ролі, щоб побачити її тут.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Щоб редагувати ці дозволи, вам потрібен дозвіл \"$permission\".';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Ви не можете редагувати роль, яка на одному рівні з вашою найвищою роллю або вище за неї';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Ви не можете надати дозвіл, якого у вас немає';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Ви не можете видалити цей дозвіл, оскільки він буде видалений у вас';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Ролі успішно оновлено';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Роль успішно створено';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Роль успішно видалено';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Порядок відображення скинуто до типового';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Потрібна назва ролі';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Назвіть роль, перш ніж зберігати.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Не вдалося створити роль';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'Не вдалося оновити ролі';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Не вдалося видалити роль';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return 'Не вдалося видалити \"$name\". Спробуйте ще раз.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Не вдалося скинути порядок відображення';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Спробуйте ще раз за мить.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Ви впевнені, що хочете видалити роль $name? Усі учасники з цією роллю більше її не матимуть.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Уся спільнота';

  @override
  String get permissionCategoryMessagesMedia => 'Повідомлення та медіа';

  @override
  String get permissionCategoryModeration => 'Модерація';

  @override
  String get permissionCategoryChannelAccess => 'Доступ до каналу';

  @override
  String get permissionCategoryChannelManagement => 'Керування каналами';

  @override
  String get permissionCategoryAudioVideo => 'Аудіо та відео';

  @override
  String get permissionAdministrator => 'Адміністратор';

  @override
  String get permissionAdministratorDescription =>
      'Надає всі дозволи та обходить обмеження каналів. Дуже ризиковано.';

  @override
  String get permissionViewActivityLog => 'Переглядати журнал дій';

  @override
  String get permissionViewActivityLogDescription =>
      'Переглядати журнал дій спільноти зі змінами та діями модерації.';

  @override
  String get permissionManageCommunity => 'Керувати спільнотою';

  @override
  String get permissionManageCommunityDescription =>
      'Редагуйте глобальні налаштування, як-от назву, опис та іконку.';

  @override
  String get permissionManageRoles => 'Керувати ролями';

  @override
  String get permissionManageRolesDescription =>
      'Створювати, редагувати або видаляти ролі, нижчі за вашу найвищу роль. Також дозволяє редагувати перевизначення дозволів каналу.';

  @override
  String get permissionManageChannels => 'Керувати каналами';

  @override
  String get permissionManageChannel => 'Керувати каналом';

  @override
  String get permissionManageChannelDescription =>
      'Перейменувати та змінити налаштування цього каналу.';

  @override
  String get permissionManagePermissions => 'Керувати дозволами';

  @override
  String get permissionManagePermissionsDescription =>
      'Редагувати перевизначення дозволів для ролей і учасників у цьому каналі.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Створювати, редагувати або видаляти вебхуки для цього каналу.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Переглядати список учасників цього каналу.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Керуйте посиланнями-запрошеннями для цього каналу.';

  @override
  String get permissionOverwriteDeny => 'Заборонити';

  @override
  String get permissionOverwriteInherit => 'Нейтрально (успадкувати)';

  @override
  String get permissionOverwriteAllow => 'Дозволити';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Використовуйте ці кнопки, щоб швидко налаштувати всі дозволи.';

  @override
  String get permissionManageChannelsDescription =>
      'Створювати, редагувати або видаляти канали та категорії.';

  @override
  String get permissionKickMembers => 'Виганяти учасників';

  @override
  String get permissionBanMembers => 'Блокувати учасників';

  @override
  String get permissionCreateInviteLinks => 'Створювати посилання-запрошення';

  @override
  String get permissionChangeOwnNickname => 'Змінити власний псевдонім';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Оновлювати свій псевдонім.';

  @override
  String get permissionManageNicknames => 'Керувати псевдонімами';

  @override
  String get permissionManageNicknamesDescription =>
      'Змінювати псевдоніми інших учасників.';

  @override
  String get permissionCreateEmojiStickers => 'Створювати емоджі та стікери';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Завантажувати нові емоджі та стікери, а також керувати власними творіннями.';

  @override
  String get permissionManageEmojiStickers => 'Керувати емоджі та стікерами';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Редагувати або видаляти емоджі та стікери, створені іншими учасниками.';

  @override
  String get permissionManageWebhooks => 'Керувати вебхуками';

  @override
  String get permissionManageWebhooksDescription =>
      'Створювати, редагувати або видаляти вебхуки.';

  @override
  String get permissionSendMessages => 'Надсилати повідомлення';

  @override
  String get permissionSendTtsMessages => 'Надсилати TTS-повідомлення';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Надсилати повідомлення голосом.';

  @override
  String get permissionManageMessages => 'Керувати повідомленнями';

  @override
  String get permissionManageMessagesDescription =>
      'Видаляти повідомлення інших учасників. Закріплення керується окремо.';

  @override
  String get permissionPinMessages => 'Закріплювати повідомлення';

  @override
  String get permissionEmbedLinks => 'Вбудовувати посилання';

  @override
  String get permissionAttachFiles => 'Додавати файли';

  @override
  String get permissionMentionEveryone =>
      'Використовуйте @everyone/@here та @роль';

  @override
  String get permissionMentionEveryoneDescription =>
      'Згадувати всіх або будь-яку роль (навіть якщо роль не налаштована для згадування).';

  @override
  String get permissionUseExternalEmoji => 'Використовувати зовнішні емоджі';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Використовувати емоджі з інших спільнот.';

  @override
  String get permissionUseExternalStickers =>
      'Використовувати зовнішні стікери';

  @override
  String get permissionAddReactions => 'Додавати реакції';

  @override
  String get permissionAddReactionsDescription =>
      'Додавати нові реакції до повідомлень.';

  @override
  String get permissionBypassSlowmode => 'Обхід повільного режиму';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Ігнорувати обмеження частоти повідомлень для кожного каналу.';

  @override
  String get permissionTimeOutMembers => 'Застосовувати тайм-аут до учасників';

  @override
  String get permissionTimeOutMembersDescription =>
      'Заборонити учасникам надсилати повідомлення, реагувати та приєднуватися до голосового чату на певний час.';

  @override
  String get permissionViewChannel => 'Переглядати канал';

  @override
  String get permissionViewChannelMembers => 'Переглядати учасників каналу';

  @override
  String get permissionViewChannelMembersDescription =>
      'Переглядати список учасників каналів у цій спільноті.';

  @override
  String get permissionConnect => 'Підключитися';

  @override
  String get permissionSpeak => 'Говорити';

  @override
  String get permissionStreamVideo => 'Транслювати відео';

  @override
  String get permissionUseVoiceActivity =>
      'Використовувати голосову активність';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Без цього дозволу потрібен режим «Натисни і говори».';

  @override
  String get permissionPrioritySpeaker => 'Пріоритетний мовець';

  @override
  String get permissionMuteMembers => 'Вимикати мікрофон учасникам';

  @override
  String get permissionDeafenMembers => 'Вимикати звук учасникам';

  @override
  String get permissionMoveMembers => 'Переміщувати учасників';

  @override
  String get permissionMoveMembersDescription =>
      'Перетягуйте учасників між каналами, до яких вони мають доступ.';

  @override
  String get permissionSetVoiceRegion => 'Змінювати голосовий регіон';

  @override
  String get permissionManageThreads => 'Керувати гілками';

  @override
  String get permissionManageThreadsDescription =>
      'Перейменовувати, архівувати, блокувати й видаляти гілки, налаштовувати для них повільний режим і переглядати приватні гілки.';

  @override
  String get permissionCreatePublicThreads => 'Створювати публічні гілки';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Створювати гілки, які бачать усі, хто може переглядати канал.';

  @override
  String get permissionCreatePrivateThreads => 'Створювати приватні гілки';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Створювати гілки лише за запрошенням.';

  @override
  String get permissionSendMessagesInThreads =>
      'Надсилати повідомлення в гілках';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Надсилати повідомлення в гілках і дописах форуму.';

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
  String get threadErrorArchived => 'Цю гілку заархівовано.';

  @override
  String get threadErrorLocked =>
      'Цю гілку заблоковано. Лише модератори можуть писати в ній або знову відкрити її.';

  @override
  String get threadErrorAlreadyCreated =>
      'Для цього повідомлення вже існує гілка.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Ця спільнота досягла ліміту активних гілок.';

  @override
  String get threadErrorMaxMembers => 'Ця гілка досягла ліміту учасників.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'У цьому форумі можна закріпити лише один допис.';

  @override
  String get threadErrorMaxForumTags => 'Форум може мати не більше 20 тегів.';

  @override
  String get threadErrorTagNamesUnique => 'Назви тегів мають бути унікальними.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Перш ніж вимагати теги, додайте тег, який можуть використовувати всі.';

  @override
  String get threadErrorTagRequired =>
      'Оберіть принаймні один тег для цього допису.';

  @override
  String get threadErrorUnknownTag => 'Один із вибраних тегів більше не існує.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Ці налаштування сповіщень недійсні для гілки.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Дописи ще індексуються. Спробуйте ще раз за мить.';

  @override
  String get threadErrorInvalidChannelType =>
      'Ця дія недоступна в цьому каналі.';

  @override
  String get threadCreate => 'Створити гілку';

  @override
  String get threadName => 'Назва гілки';

  @override
  String get threadNameRequired => 'Дайте гілці назву.';

  @override
  String get threadNewThreadPlaceholder => 'Нова гілка';

  @override
  String get threadPrivate => 'Приватна гілка';

  @override
  String get threadPrivateDescription =>
      'Цю гілку можуть бачити лише запрошені вами люди та модератори.';

  @override
  String get threadStarterMessage => 'Повідомлення';

  @override
  String get threadStarterMessagePlaceholder =>
      'Введіть повідомлення, щоб розпочати розмову!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Ви зможете створити ще одну гілку через $seconds секунди.',
      many: 'Ви зможете створити ще одну гілку через $seconds секунд.',
      few: 'Ви зможете створити ще одну гілку через $seconds секунди.',
      one: 'Ви зможете створити ще одну гілку через $seconds секунду.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Не вдалося створити гілку: $detail';
  }

  @override
  String get threadBrowserTitle => 'Гілки';

  @override
  String get threadBrowserActive => 'Активні';

  @override
  String get threadBrowserArchived => 'Закриті';

  @override
  String get threadBrowserJoined => 'Ви приєдналися';

  @override
  String get threadBrowserOtherActive => 'Інші активні гілки';

  @override
  String get threadBrowserPublic => 'Публічні гілки';

  @override
  String get threadBrowserPrivate => 'Приватні гілки';

  @override
  String get threadBrowserEmpty =>
      'Гілок немає. Гілка — це тимчасовий текстовий канал, який допомагає зосередитися на одній розмові.';

  @override
  String get threadBrowserArchivedEmpty => 'Закритих гілок немає.';

  @override
  String get threadBrowserLoadMore => 'Завантажити ще';

  @override
  String get threadBrowserSearch => 'Шукати гілки';

  @override
  String get threadBrowserSearchEmpty => 'Немає відповідних гілок';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Спробуйте іншу назву або перевірте іншу вкладку.';

  @override
  String get threadBrowserSearchFailed =>
      'Не вдалося виконати пошук у гілках. Спробуйте пізніше.';

  @override
  String get threadBrowserSearchIndexing =>
      'Пошук для цієї спільноти ще готується. Невдовзі спробуємо ще раз...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count повідомлення',
      many: '$count повідомлень',
      few: '$count повідомлення',
      one: '$count повідомлення',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Деякі згадані ролі не було додано до цієї гілки.';

  @override
  String get threadMembers => 'Учасники гілки';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count учасника',
      many: '$count учасників',
      few: '$count учасники',
      one: '$count учасник',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'До цієї гілки ще ніхто не приєднався.';

  @override
  String threadRemoveMember(String name) {
    return 'Видалити $name з гілки';
  }

  @override
  String get threadJoin => 'Приєднатися до гілки';

  @override
  String get threadLeave => 'Вийти з гілки';

  @override
  String get threadJoinNotice =>
      'Приєднайтеся до цієї гілки, щоб відстежувати її у списку каналів і отримувати сповіщення.';

  @override
  String get threadArchivedNotice =>
      'Цю гілку закрито. Якщо надіслати повідомлення, її буде знову відкрито.';

  @override
  String get threadLockedNotice =>
      'Цю гілку заблоковано. Лише модератори можуть надсилати повідомлення.';

  @override
  String get threadArchive => 'Закрити гілку';

  @override
  String get threadUnarchive => 'Знову відкрити гілку';

  @override
  String get threadLock => 'Заблокувати гілку';

  @override
  String get threadUnlock => 'Розблокувати гілку';

  @override
  String get threadDelete => 'Видалити гілку';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Ви впевнені, що хочете видалити $threadName? Цю дію не можна скасувати.';
  }

  @override
  String get threadDeleted => 'Гілку видалено';

  @override
  String get threadMarkAsRead => 'Позначити як прочитане';

  @override
  String get threadMute => 'Вимкнути сповіщення гілки';

  @override
  String get threadUnmute => 'Увімкнути сповіщення гілки';

  @override
  String get threadMuted => 'Сповіщення гілки вимкнено';

  @override
  String get threadUnmuted => 'Сповіщення гілки ввімкнено';

  @override
  String get threadNotificationSettings => 'Налаштування сповіщень';

  @override
  String get threadNotificationParentDefault =>
      'Використовувати стандартні налаштування каналу';

  @override
  String get threadCopyLink => 'Копіювати посилання';

  @override
  String get threadCopyId => 'Копіювати ID гілки';

  @override
  String get threadMoreOptions => 'Більше опцій';

  @override
  String get threadSettings => 'Налаштування гілки';

  @override
  String get threadSettingsSaved => 'Налаштування гілки збережено';

  @override
  String get threadAutoArchive => 'Приховувати після неактивності';

  @override
  String get threadAutoArchiveDescription =>
      'Гілка перестає відображатися в списку каналів після цього періоду неактивності.';

  @override
  String get threadDefaultAutoArchive =>
      'Типово приховувати після неактивності';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Нові гілки перестають відображатися в списку каналів після цього періоду неактивності.';

  @override
  String get threadDefaultSlowmode => 'Повільний режим гілок за замовчуванням';

  @override
  String get threadAutoArchiveOneHour => '1 година';

  @override
  String get threadAutoArchiveOneDay => '24 години';

  @override
  String get threadAutoArchiveThreeDays => '3 дні';

  @override
  String get threadAutoArchiveOneWeek => '1 тиждень';

  @override
  String get threadInvitable => 'Дозволити будь-кому запрошувати';

  @override
  String get threadInvitableDescription =>
      'Учасники цієї приватної гілки можуть додавати інших людей.';

  @override
  String threadStartedBy(String name) {
    return 'Автор: $name';
  }

  @override
  String get threadStarterDeleted => 'Оригінальне повідомлення видалено.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username створив(ла) гілку: $threadLink. Переглянути $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'усі гілки';

  @override
  String get systemThreadCreatedThreadFallback => 'гілку';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username створив(ла) гілку.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Ще немає власних емоджі.';

  @override
  String get guildSettingsStickersEmpty => 'Ще немає власних стікерів.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Перевірка учасників';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Виберіть, що повинні мати учасники, перш ніж вони зможуть писати в каналах або надсилати особисті повідомлення учасникам спільноти.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Учасники з ролями можуть обходити ці перевірки. Для публічних просторів радимо ввімкнути перевірку.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Спільноти в розділі «Огляд» потребують щонайменше підтвердження електронної пошти. Поки ваша спільнота є в розділі «Огляд», не можна вибрати «Немає».';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Контент для дорослих і попередження про вміст';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Налаштуйте позначення контенту для дорослих та необов\'язкові попередження про контент для учасників.';

  @override
  String get guildSettingsModerationMatureToggle => 'Контент для дорослих';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Позначте цю спільноту як таку, що містить контент для дорослих.';

  @override
  String get guildSettingsVerificationNone => 'Немає';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Перевірка не потрібна.';

  @override
  String get guildSettingsVerificationLow => 'Низький';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Потрібна підтверджена електронна адреса.';

  @override
  String get guildSettingsVerificationMedium => 'Середній';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Вимагає підтвердженої адреси електронної пошти та облікового запису, створеного щонайменше 5 хвилин тому.';

  @override
  String get guildSettingsVerificationHigh => 'Високий';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Потрібні всі вимоги рівня «Середній», а також членство в спільноті щонайменше 10 хвилин.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Відстежуйте дії модераторів у спільноті.';

  @override
  String get guildSettingsAuditLogEmpty => 'Журнал поки порожній';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Тут відображатимуться дії модерації та зміни спільноти.';

  @override
  String get guildSettingsAuditLogFilterFailed =>
      'Couldn\'t load that filter. Choose it again to retry.';

  @override
  String get guildSettingsAuditLogLoadMoreFailed =>
      'Couldn\'t load older entries.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Усі користувачі';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Усі дії';

  @override
  String get guildSettingsAuditLogNoReason => 'Причина не була надана.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Невідомий користувач';

  @override
  String get guildSettingsAuditLogReason => 'Причина';

  @override
  String get guildSettingsAuditLogSomeone => 'хтось';

  @override
  String get guildSettingsAuditLogSomething => 'щось';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'невідома сутність';

  @override
  String get guildSettingsAuditLogNothing => 'нічого';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Невідома ціль';

  @override
  String get auditLogActionGuildUpdate => 'Спільноту оновлено';

  @override
  String get auditLogActionChannelCreate => 'Канал створено';

  @override
  String get auditLogActionChannelUpdate => 'Канал оновлено';

  @override
  String get auditLogActionChannelDelete => 'Канал видалено';

  @override
  String get auditLogActionThreadCreate => 'Створено гілку';

  @override
  String get auditLogActionThreadUpdate => 'Гілку оновлено';

  @override
  String get auditLogActionThreadDelete => 'Гілку видалено';

  @override
  String get auditLogActionChannelOverwriteCreate => 'Додано перекриття каналу';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Оновлено перекриття каналу';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Видалено перекриття каналу';

  @override
  String get auditLogActionMemberKick => 'Учасника вигнано';

  @override
  String get auditLogActionMemberPrune => 'Учасників видалено';

  @override
  String get auditLogActionMemberBanAdd => 'Учасника заблоковано';

  @override
  String get auditLogActionMemberBanRemove => 'Учасника розблоковано';

  @override
  String get auditLogActionMemberUpdate => 'Учасника оновлено';

  @override
  String get auditLogActionMemberRoleUpdate => 'Ролі учасника оновлено';

  @override
  String get auditLogActionMemberMove => 'Учасника переміщено';

  @override
  String get auditLogActionMemberDisconnect => 'Учасника відключено';

  @override
  String get auditLogActionBotAdd => 'Додано бота';

  @override
  String get auditLogActionRoleCreate => 'Роль створено';

  @override
  String get auditLogActionRoleUpdate => 'Роль оновлено';

  @override
  String get auditLogActionRoleDelete => 'Роль видалено';

  @override
  String get auditLogActionInviteCreate => 'Запрошення створено';

  @override
  String get auditLogActionInviteUpdate => 'Запрошення оновлено';

  @override
  String get auditLogActionInviteDelete => 'Запрошення видалено';

  @override
  String get auditLogActionWebhookCreate => 'Вебхук створено';

  @override
  String get auditLogActionWebhookUpdate => 'Вебхук оновлено';

  @override
  String get auditLogActionWebhookDelete => 'Вебхук видалено';

  @override
  String get auditLogActionEmojiCreate => 'Емодзі створено';

  @override
  String get auditLogActionEmojiUpdate => 'Емоджі оновлено';

  @override
  String get auditLogActionEmojiDelete => 'Емоджі видалено';

  @override
  String get auditLogActionStickerCreate => 'Стікер створено';

  @override
  String get auditLogActionStickerUpdate => 'Стікер оновлено';

  @override
  String get auditLogActionStickerDelete => 'Стікер видалено';

  @override
  String get auditLogActionMessageDelete => 'Повідомлення видалено';

  @override
  String get auditLogActionMessageBulkDelete => 'Повідомлення видалено';

  @override
  String get auditLogActionMessagePin => 'Повідомлення закріплено';

  @override
  String get auditLogActionMessageUnpin => 'Повідомлення відкріплено';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor оновив налаштування спільноти.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor створив(ла) канал $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor оновив(ла) канал $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor видалив(ла) канал $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor створив(ла) гілку $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor оновив(ла) гілку $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor видалив(ла) гілку $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor додав(ла) дозволи для каналу для $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor додав(ла) дозволи для каналу для $target у каналі $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor оновив(ла) дозволи для каналу для $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor оновив(ла) дозволи для каналу для $target у каналі $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor видалив(ла) дозволи для каналу для $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor видалив(ла) дозволи для каналу для $target у каналі $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor вигнав(ла) $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor заблокував(ла) $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor розблокував(ла) $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor оновив(ла) $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor оновив(ла) ролі для $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor видалив(ла) неактивних учасників.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor видалив(ла) учасників, неактивних протягом $days днів.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor перемістив(ла) $target до іншого голосового каналу.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor перемістив(ла) $target до каналу $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor відключив(ла) $target від голосу.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor додав(ла) бота $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor створив(ла) роль $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor оновив(ла) роль $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor видалив(ла) роль $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor створив(ла) запрошення $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor створив(ла) запрошення $target для каналу $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor оновив(ла) запрошення $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor оновив(ла) запрошення $target для каналу $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor видалив(ла) запрошення $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor видалив(ла) запрошення $target для каналу $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor створив(ла) вебхук $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor оновив(ла) вебхук $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor видалив(ла) вебхук $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor додав емоджі $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor оновив емоджі $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor видалив емоджі $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor додав стікер $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor оновив стікер $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor видалив стікер $target.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor видалив повідомлення.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor видалив повідомлення в каналі $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor видалив кілька повідомлень.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor видалив $count повідомлень.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor видалив кілька повідомлень у каналі $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor видалив $count повідомлень у каналі $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor закріпив повідомлення.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor закріпив повідомлення в каналі $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor відкріпив повідомлення.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor відкріпив повідомлення в каналі $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor виконав дію аудиту над $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Оновлено $field з $oldValue до $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Встановлено $field на $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Очищено $field (було $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Оновлено $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Спільноту перейменовано на $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon => 'Оновлено іконку спільноти.';

  @override
  String get auditLogChangePausedInvites => 'Призупинено запрошення.';

  @override
  String get auditLogChangeResumedInvites => 'Відновлено запрошення.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => 'Увімкнено окремий банер.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner => 'Вимкнено окремий банер.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Дозволено гнучкі назви текстових каналів.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Заборонено гнучкі назви текстових каналів.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Приховано корону власника спільноти.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Корону власника спільноти знову показано.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Дозволено іншим клонувати емоджі цієї спільноти.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Заборонено іншим клонувати емоджі цієї спільноти.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Дозволено іншим клонувати стікери цієї спільноти.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Заборонено іншим клонувати стікери цієї спільноти.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Канал перейменовано на $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Тему очищено.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Тему оновлено до $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Увімкнено контент для дорослих.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Вимкнено контент для дорослих.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Нікнейм встановлено на $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Нікнейм $nickname видалено.';
  }

  @override
  String get auditLogChangeMutedMember => 'Учасника вимкнено.';

  @override
  String get auditLogChangeUnmutedMember => 'Учасника увімкнено.';

  @override
  String get auditLogChangeDeafenedMember => 'Учасника заглушено.';

  @override
  String get auditLogChangeUndeafenedMember => 'Учасника розглушено.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Додано $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Видалено $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Встановлено значок ролі: $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Змінено значок ролі з $oldEmoji на $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Видалено значок ролі';

  @override
  String get auditLogChangeRoleIconSet => 'Встановлено власну іконку ролі';

  @override
  String get auditLogChangeRoleIconChanged => 'Змінено власну іконку ролі';

  @override
  String get auditLogChangeRoleIconRemoved => 'Видалено власну іконку ролі';

  @override
  String auditLogOptionChannel(String value) {
    return 'Канал: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Повідомлення: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Запрошено через $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалено $count повідомлень.',
      one: 'Видалено $count повідомлення.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Видалено $count учасників.',
      one: 'Видалено $count учасника.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Це запрошення ніколи не закінчується.';

  @override
  String get auditLogOptionTemporaryMembership => 'Надає тимчасове членство.';

  @override
  String get auditLogOptionPermanentMembership => 'Надає постійне членство.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Переглядайте всі вебхуки, налаштовані у вашій спільноті, та керуйте ними.';

  @override
  String get guildSettingsWebhooksEmpty => 'Вебхуків немає';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'У цій спільноті ще немає вебхуків. Перейдіть до $channelSettingsPath, щоб створити один.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Щоб переглядати та редагувати вебхуки для цієї спільноти, вам потрібен дозвіл \"$permission\".';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Не вдалося завантажити вебхуки';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Сталася помилка під час завантаження вебхуків. Спробуйте ще раз.';

  @override
  String get guildSettingsWebhooksUpdated => 'Вебхуки оновлено';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'Не вдалося оновити вебхуки';

  @override
  String get guildSettingsUnknownChannel => 'Невідомий канал';

  @override
  String get guildSettingsCopiedUrl => 'URL скопійовано в буфер обміну';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Додайте свою спільноту до розділу «Огляд», щоб інші могли знайти її та приєднатися.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Недостатньо учасників';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count учасника',
      many: '$count учасників',
      few: '$count учасники',
      one: '$count учасник',
    );
    return 'Щоб спільноту можна було додати до розділу «Огляд», у ній має бути щонайменше $_temp0.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Статус:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Очікує';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Схвалено';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Відхилено';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Видалено';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Причина: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Ваша спільнота є в розділі «Огляд». Ви можете оновити деталі оголошення нижче або відкликати його, щоб прибрати спільноту звідти.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Ваша заявка очікує на розгляд. Ви все ще можете оновити деталі оголошення або відкликати заявку.';

  @override
  String get guildSettingsDiscoveryCategory => 'Категорія';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Виберіть категорію, яка найкраще описує вашу спільноту. Ви можете змінити це будь-коли.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Основна мова';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Мова, якою спілкується більшість вашої спільноти. За нею фільтруються результати в розділі «Огляд».';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Опис';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Опишіть, про що ваша спільнота';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Потрібен опис.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Опис має бути щонайменше на $minLength символів.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Опис має бути не довшим за $maxLength символів.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Власні теги';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'До $maxTags тегів допомагають людям знаходити вашу спільноту. Вони показуються, коли люди шукають у розділі «Огляд».';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Додайте тег і натисніть Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Додати';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Видалити тег $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Не вдалося додати тег';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Теги мають містити від 2 до $maxLength буквено-цифрових символів.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Можна додати щонайбільше $maxTags тегів.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Застосувати';

  @override
  String get guildSettingsDiscoverySave => 'Зберегти';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Відкликати';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Заявку до розділу «Огляд» надіслано';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Оголошення в розділі «Огляд» оновлено';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Заявку до розділу «Огляд» відкликано';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Не вдалося відкликати заявку';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Спробуйте ще раз за мить.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Пошук за іменем користувача або ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count учасників';
  }

  @override
  String get guildMembersRecentTitle => 'Нові учасники';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Показано $displayedCount з $totalCount учасників';
  }

  @override
  String get guildMembersSort => 'Сортування';

  @override
  String get guildSettingsMembersSortNewest => 'Спочатку найновіші';

  @override
  String get guildMembersSortOldest => 'Спочатку найстаріші';

  @override
  String get guildMembersColumnName => 'Назва';

  @override
  String get guildMembersColumnMemberSince => 'Учасник з';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'У $productName з';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Спосіб приєднання';

  @override
  String get guildMembersColumnRoles => 'Ролі';

  @override
  String get guildMembersFilterMemberSince => 'Фільтрувати за датою приєднання';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Фільтрувати за датою створення облікового запису';

  @override
  String get guildMembersFilterJoinMethod =>
      'Фільтрувати за способом приєднання';

  @override
  String get guildMembersFilterRoles => 'Фільтрувати за ролями';

  @override
  String get guildMembersFilterAll => 'Усі';

  @override
  String get guildMembersFilterPast1Hour => 'Остання година';

  @override
  String get guildMembersFilterPast24Hours => 'Останні 24 години';

  @override
  String get guildMembersFilterPast7Days => 'Останні 7 днів';

  @override
  String get guildMembersFilterPast2Weeks => 'Останні 2 тижні';

  @override
  String get guildMembersFilterPast3Weeks => 'Останні 3 тижні';

  @override
  String get guildMembersFilterPast4Weeks => 'Останні 4 тижні';

  @override
  String get guildMembersFilterPast3Months => 'Останні 3 місяці';

  @override
  String get guildMembersFilterCustomRange => 'Власний діапазон...';

  @override
  String get guildMembersDateRangeTitle => 'Вибрати період';

  @override
  String get guildMembersDateAfter => 'Після дати';

  @override
  String get guildMembersDateBefore => 'До дати';

  @override
  String get guildMembersClearAll => 'Очистити все';

  @override
  String get guildMembersRowsPerPage => 'Рядків на сторінку';

  @override
  String get guildMembersEmptySearch => 'Ніхто не відповідає цьому пошуку.';

  @override
  String get guildMembersLoadError =>
      'Під час завантаження учасників сталася помилка. Спробуйте пізніше.';

  @override
  String get guildMembersIndexing => 'Індексуємо учасників…';

  @override
  String get guildMembersJoinSourceCreator => 'Творець спільноти';

  @override
  String get guildMembersJoinSourceInvite => 'Запросити';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Запрошення ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Запрошено $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Персоналізована URL-адреса';

  @override
  String get guildMembersJoinSourceBotInvite => 'Запрошення бота';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Адміністратор платформи';

  @override
  String get guildMembersJoinSourceDiscovery => 'Огляд';

  @override
  String get guildMembersJoinMethodUnknown => 'Невідомо';

  @override
  String get guildMembersCommunityOwner => 'Власник спільноти';

  @override
  String get guildMembersViewAllRoles => 'Переглянути всі ролі';

  @override
  String get guildMembersJoinedJustNow => 'Щойно';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилин тому',
      one: '$count хвилину тому',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count годин тому',
      one: '$count годину тому',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Учасники';

  @override
  String get guildSettingsInvitesTitle => 'Запрошення';

  @override
  String get guildSettingsInvitesDescription =>
      'Переглянути всі запрошення для цієї спільноти. Щоб створити нове запрошення, перейдіть до каналу та скористайтеся кнопкою запрошення.';

  @override
  String get guildSettingsInvitesEmpty => 'Немає посилань-запрошень';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Ця спільнота ще не має посилань-запрошень. Перейдіть до каналу та створіть запрошення, щоб запросити людей.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Не вдалося завантажити запрошення';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Сталася помилка під час завантаження запрошень. Спробуйте ще раз.';

  @override
  String get guildSettingsInvitesTryAgain => 'Спробувати ще раз';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Показувати дату створення замість дати закінчення';

  @override
  String get guildSettingsInvitesPauseInvites => 'Призупинити запрошення';

  @override
  String get guildSettingsInvitesEnableInvites => 'Увімкнути запрошення';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Призупинити запрошення для цієї спільноти';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Увімкнути запрошення для цієї спільноти';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Призупинити запрошення? Нові користувачі не зможуть приєднатися за посиланнями-запрошеннями, доки ви їх не ввімкнете знову. На наявних учасників це не вплине.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Увімкнути запрошення? Користувачі знову зможуть приєднуватися до цієї спільноти за посиланнями-запрошеннями.';

  @override
  String get guildSettingsInvitesPause => 'Пауза';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Запрошення для цієї спільноти призупинено.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Запрошення призупинено, оскільки $productName виявив потенційний рейд. Нові користувачі наразі не можуть приєднатися.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Хто запросив:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Канал:';

  @override
  String get guildSettingsInvitesLabelCode => 'Код:';

  @override
  String get guildSettingsInvitesLabelUses => 'Кількість використань:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Створено:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Закінчується:';

  @override
  String get guildSettingsInvitesUnknown => 'Невідомо';

  @override
  String get guildSettingsInvitesNoCategory => 'Без категорії';

  @override
  String get guildSettingsInvitesExpired => 'Термін дії закінчився';

  @override
  String get guildSettingsInvitesNever => 'Ніколи';

  @override
  String get guildSettingsInvitesCopyLink => 'Копіювати посилання-запрошення';

  @override
  String get guildSettingsInvitesRevoke => 'Скасувати запрошення';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Не вдалося скасувати запрошення';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Посилання, можливо, досі працює. Спробуйте ще раз за мить.';

  @override
  String get guildSettingsBansDescription =>
      'Переглядайте заблокованих користувачів та керуйте ними.';

  @override
  String get guildSettingsBansSearchHint => 'Пошук заблокованих';

  @override
  String get guildSettingsBansEmpty => 'Немає заблокованих користувачів.';

  @override
  String get guildSettingsBanExpiresLabel => 'Закінчується';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Не знайдено блокувань, які відповідають вашому пошуку.';

  @override
  String get guildSettingsBanDetailsTitle => 'Деталі блокування';

  @override
  String get guildSettingsBanViewDetails => 'Переглянути деталі';

  @override
  String get guildSettingsBannedOn => 'Дата блокування';

  @override
  String get guildSettingsBannedBy => 'Ким заблоковано';

  @override
  String get guildSettingsRevokeBanTitle => 'Скасувати блокування';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Ви впевнені, що хочете скасувати блокування для $displayName? Вони зможуть знову приєднатися до спільноти.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Блокування для $displayName скасовано';
  }

  @override
  String get guildSettingsCommunitySettings => 'Налаштування спільноти';

  @override
  String get guildSettingsDeleteCommunity => 'Видалити спільноту';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Ви впевнені, що хочете видалити цю спільноту? Цю дію не можна скасувати. Усі канали, повідомлення та налаштування буде видалено назавжди.';

  @override
  String get guildSettingsCommunityDeleted => 'Спільноту видалено';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Не вдалося видалити цю спільноту';

  @override
  String get guildSettingsCategoryExpressions => 'Емоджі та стікери';

  @override
  String get guildSettingsCategoryCommunity => 'Спільнота';

  @override
  String get guildSettingsCategoryIntegrations => 'Інтеграції';

  @override
  String get guildSettingsCategoryPeople => 'Люди';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Брендування';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Оновіть іконку, назву, банер та фон запрошення';

  @override
  String get guildSettingsOverviewBannerUpload => 'Завантажити банер';

  @override
  String get guildSettingsOverviewIdleTitle => 'Налаштування неактивності';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Налаштуйте AFK-канал та тайм-аут';

  @override
  String get guildSettingsOverviewSystemTitle => 'Система та привітання';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Виберіть призначення для системних повідомлень та повідомлень привітання';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Сповіщення за замовчуванням';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Спільноти з понад 250 учасниками автоматично переходять на налаштування «Лише згадки». Ваші початкові налаштування зберігаються та будуть відновлені, якщо кількість учасників спільноти стане меншою за 250.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Дозволити гнучкі назви текстових каналів';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Сховати корону власника спільноти';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Окремий банер';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Показує банер в окремому розділі під заголовком спільноти.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Завантажити іконку';

  @override
  String get guildSettingsOverviewRemoveImage => 'Видалити';

  @override
  String get guildSettingsOverviewSplashTitle => 'Фон запрошення';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'Фон вбудованого чату';

  @override
  String get guildSettingsOverviewUploadBackground => 'Завантажити фон';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'Без банера спільноти';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Без фону запрошення';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Попередній перегляд';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Подивіться, як ваше запрошення виглядає для відвідувачів.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Назви текстових каналів';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Корона власника спільноти';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Налаштуйте, чи відображається значок корони поруч із власником спільноти';

  @override
  String get guildSettingsSplashCardAlignment => 'Вирівнювання картки';

  @override
  String get guildSettingsSplashAlignmentCenter => 'По центру';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Ліворуч';

  @override
  String get guildSettingsSplashAlignmentRight => 'Праворуч';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Застосовується лише на широких екранах.';

  @override
  String get permissionReadMessageHistory => 'Читати історію повідомлень';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Змінити, що можуть бачити користувачі без \"$permission\"';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Використовуйте окреме модальне вікно, щоб встановити дату граничного перегляду історії повідомлень для учасників, які не мають дозволу $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Відкрити налаштування порогу історії повідомлень';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Поріг історії повідомлень';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Увімкнути поріг історії повідомлень';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Порогова дата';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Учасники без дозволу «Читати історію повідомлень» можуть переглядати повідомлення, надіслані після цієї дати.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Поріг історії повідомлень оновлено';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Дозволити великі літери та пробіли в назвах текстових каналів. Якщо вимкнено, у назвах дозволені лише малі літери, дефіси та підкреслення.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Приховує значок корони поруч із власником спільноти на всіх поверхнях.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Анімовані значки вимагають функції спільноти «Анімований значок».';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Анімовані банери вимагають функції спільноти «Анімований банер».';

  @override
  String get guildSettingsAfkChannel => 'Канал AFK / неактивних';

  @override
  String get guildSettingsAfkChannelHint =>
      'Переміщуйте учасників до цього каналу, коли вони неактивні.';

  @override
  String get guildSettingsNoAfkChannel => 'Немає каналу AFK';

  @override
  String get guildSettingsAfkTimeout => 'Час очікування неактивності';

  @override
  String get guildSettingsAfkTimeout1Min => '1 хвилина';

  @override
  String get guildSettingsAfkTimeout5Min => '5 хвилин';

  @override
  String get guildSettingsAfkTimeout15Min => '15 хвилин';

  @override
  String get guildSettingsAfkTimeout30Min => '30 хвилин';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 година';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds секунд';
  }

  @override
  String get guildSettingsSystemChannel => 'Канал призначення';

  @override
  String get guildSettingsSystemChannelHint =>
      'Привітання та системні повідомлення з\'являтимуться тут.';

  @override
  String get guildSettingsNoSystemChannel => 'Системного каналу немає';

  @override
  String get guildSettingsHideJoinMessages =>
      'Приховати повідомлення про приєднання';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Приховує повідомлення про вхід у цільовий канал.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Налаштування сповіщень за замовчуванням';

  @override
  String get guildSettingsNotificationsAll => 'Усі повідомлення';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Сповіщати про всі повідомлення';

  @override
  String get guildSettingsNotificationsMentions => 'Лише згадки';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Сповіщати лише про згадки';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Макс. 10 МБ. Мінімум: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Макс. 10 МБ. Мінімум: 960×540px (16:9). Відображається у вбудованих запрошеннях у чаті.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Фільтрування вмісту';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Автоматично перевіряти повідомлення на наявність відвертого вмісту в каналах, не позначених як вміст для дорослих.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Спільноти в розділі «Огляд» мають перевіряти повідомлення від усіх учасників. Поки ваша спільнота є в розділі «Огляд», цей параметр не можна змінити.';

  @override
  String get guildSettingsContentFilterOff => 'Вимкнено';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Дозволити спільноті модерувати себе';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Фільтрувати учасників без ролей';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Рекомендовано для більшості спільнот';

  @override
  String get guildSettingsContentFilterAll => 'Фільтрувати всіх';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Максимальний захист для сімейних спільнот';

  @override
  String get guildSettingsContentWarningToggle =>
      'Показувати попередження про вміст';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Вмикає запит на згоду перед входом у будь-який канал.';

  @override
  String get guildSettingsContentWarningText => 'Власний текст попередження';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Тут міститься делікатний вміст.';

  @override
  String get guildSettingsModeration2faTitle => 'Вимога 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Вимагати двофакторну автентифікацію для модераторів, перш ніж вони зможуть забороняти, виганяти, тимчасово блокувати або видаляти повідомлення.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Вимагати 2FA для дій модерації';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Увімкніть двофакторну автентифікацію в обліковому записі, щоб змінити цей параметр';

  @override
  String get guildSettingsEmojiSearchHint => 'Пошук емоджі';

  @override
  String get guildSettingsEmojiUploadTitle => 'Завантажити емоджі';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Слоти для емоджі';

  @override
  String get guildSettingsEmojiDropZone => 'Перетягніть файли емоджі сюди';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Не вдалося завантажити емоджі. Спробуйте пізніше.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Не знайдено емоджі, що відповідають вашому пошуку.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Ви досягли максимальної кількості емоджі. Видаліть деякі наявні емоджі, щоб звільнити місце.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Назви емоджі мають містити щонайменше 2 символи та можуть складатися з літер, цифр і підкреслень. Розмір емоджі має бути меншим за $maxSize. Статичні зображення автоматично змінюються до розміру 128x128 пікселів і стискаються. Анімовані емоджі та SVG мають одразу відповідати обмеженню.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Деякі емоджі не вдалося додати';

  @override
  String get guildSettingsEmojiRenameTitle => 'Перейменувати емоджі';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 символи: літери, цифри, підкреслення.';

  @override
  String get guildSettingsEmojiColumnName => 'Назва';

  @override
  String get guildSettingsEmojiColumnUploader => 'Ким завантажено';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Видалити емоджі';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Видалити :$name:? Це неможливо скасувати.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Видалити цей емоджі зі сховища та CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Назва емоджі має містити щонайменше 2 символи';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Назва емоджі має бути не довшою ніж 32 символи';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Недійсна назва емоджі';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Не вдалося перейменувати цей емоджі';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Не вдалося видалити цей емоджі';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Дозволити іншим клонувати ваші емоджі';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Якщо ввімкнено, учасники інших спільнот можуть використовувати ярлик \"Клонувати\" в програмі в один клік для ваших власних емоджі. Це не заважає їм зберігати зображення та завантажувати його самостійно.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Дозволити іншим клонувати ваші стікери';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Якщо ввімкнено, учасники інших спільнот зможуть використовувати вбудовану функцію \"Клонувати\" в один клік для ваших стікерів. Це не завадить їм зберігати зображення та завантажувати їх самостійно.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Лише учасники з дозволом \"$permission\" можуть це змінити.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Не вдалося оновити клонування емоджі';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Не вдалося оновити клонування стікерів';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Неанімовані емоджі ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Анімовані емоджі ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Пошук стікерів';

  @override
  String get guildSettingsStickerSlotsTitle => 'Слоти для стікерів';

  @override
  String get guildSettingsStickerUploadTitle => 'Завантажити стікер';

  @override
  String get guildSettingsStickerDropZone =>
      'Перетягніть файл стікера сюди (по одному)';

  @override
  String get guildSettingsStickerDensity => 'Щільність стікерів';

  @override
  String get guildSettingsStickerDensityCozy => 'Затишний';

  @override
  String get guildSettingsStickerDensityCompact => 'Компактний';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Не вдалося завантажити стікери';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Під час завантаження стікерів сталася помилка. Спробуйте ще раз.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Не знайдено стікерів за вашим запитом.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Ви досягли максимальної кількості стікерів. Видаліть деякі наявні стікери, щоб звільнити місце.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Стікери зберігаються у розмірі 320x320 пікселів і повинні бути меншими за $maxSize. Статичні зображення автоматично масштабуються та стискаються. Анімовані стікери та SVG мають одразу відповідати обмеженню.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Додати стікер';

  @override
  String get guildSettingsStickerEditTitle => 'Редагувати стікер';

  @override
  String get guildSettingsStickerNameLabel => 'Назва';

  @override
  String get guildSettingsStickerNameHint => 'Мій чудовий стікер';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Опис';

  @override
  String get guildSettingsStickerDescriptionHint => 'Опишіть стікер';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Теги ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Додати тег';

  @override
  String get guildSettingsStickerTagAdd => 'Додати';

  @override
  String get guildSettingsStickerNameRequired => 'Необхідно вказати назву';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Назва має містити щонайменше 2 символи';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Ім\'я має містити не більше 30 символів';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Опис має містити не більше 500 символів';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Не вдалося створити цей стікер';

  @override
  String get guildSettingsStickerDeleteTitle => 'Видалити стікер';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Видалити \"$name\"? Це не можна буде скасувати.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Видалити цей стікер зі сховища та CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Не вдалося видалити цей стікер';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Щоб створити вебхук, відкрийте $channelSettingsPath. Тут ви все ще можете редагувати та впорядковувати всі наявні вебхуки.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Заблоковані користувачі';

  @override
  String get guildSettingsInvitesTableInviter => 'Хто запросив';

  @override
  String get guildSettingsInvitesTableChannel => 'Канал';

  @override
  String get guildSettingsInvitesTableCode => 'Код';

  @override
  String get guildSettingsInvitesTableUses => 'Використань';

  @override
  String get guildSettingsInvitesTableCreated => 'Створено';

  @override
  String get guildSettingsInvitesTableExpires => 'Закінчується';

  @override
  String get guildSettingsAuditLogFilterUser => 'Фільтрувати за користувачем';

  @override
  String get guildSettingsAuditLogFilterAction => 'Фільтрувати за дією';

  @override
  String get createDm => 'Створити приватний чат';

  @override
  String get createGroupDm => 'Створити груповий чат';

  @override
  String get createDmNewMessage => 'Нове повідомлення';

  @override
  String get createDmSelectFriends => 'Вибрати друзів';

  @override
  String get createDmChooseFriendsSubtitle => 'Виберіть друзів для листування.';

  @override
  String get createDmSearchFriends => 'Пошук друзів';

  @override
  String get createDmNoFriendsFound => 'Друзів не знайдено';

  @override
  String get createDmNoFriendsYet => 'У вас ще немає друзів';

  @override
  String get createDmClaimToStartDms =>
      'Зареєструйте свій обліковий запис, щоб писати особисті повідомлення.';

  @override
  String get createDmVerifyToStartDms =>
      'Підтвердьте свою електронну пошту, щоб писати особисті повідомлення.';

  @override
  String get createDmVerifyYourEmail => 'Підтвердьте свою електронну пошту';

  @override
  String get createDmNewGroup => 'Нова група';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Створити нову групу з $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Підтвердити нову групу';

  @override
  String get createDmCreateNewGroup => 'Створити нову групу';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Видалити $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'У вас уже є група з цими користувачами. Ви справді хочете створити нову? Це теж нормально!';

  @override
  String get createDmNoActivityYet => 'Ще немає активності';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Деяких користувачів не можна додати';

  @override
  String get createDmCreateWithoutThem => 'Створити без них';

  @override
  String get createDmUnaddableIntro =>
      'Цих людей не можна додати до цього групового чату:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Створити груповий DM з рештою $count учасників і пропустити інших?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Не залишилося одержувачів, щоб створити груповий чат.';

  @override
  String get createDmUnaddableUserNotFound => 'Користувача не знайдено';

  @override
  String get createDmUnaddableBlocked =>
      'Ви не можете надіслати повідомлення цьому користувачеві';

  @override
  String get createDmUnaddableNotFriends => 'Не у вашому списку друзів';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Не можна додати до групових чатів';

  @override
  String get dmListMessagesTitle => 'Повідомлення';

  @override
  String get dmListDirectMessagesTitle => 'Особисті повідомлення';

  @override
  String get dmListFriendsButton => 'Друзі';

  @override
  String get keybindsSearchShortcuts => 'Пошук комбінацій клавіш';

  @override
  String get keybindSectionDefaults => 'За замовчуванням';

  @override
  String get keybindSectionMessages => 'Повідомлення';

  @override
  String get keybindSectionNavigation => 'Навігація';

  @override
  String get keybindSectionDragAndDrop => 'Перетягування';

  @override
  String get keybindSectionChat => 'Чат';

  @override
  String get keybindSectionVoiceAndVideo => 'Голосові та відеодзвінки';

  @override
  String get keybindSectionMisc => 'Різне';

  @override
  String get keybindActionShowShortcutsList =>
      'Показати список комбінацій клавіш';

  @override
  String get keybindActionCopyText => 'Копіювати текст';

  @override
  String get keybindActionMarkUnread => 'Позначити як непрочитане';

  @override
  String get keybindActionFocusTextarea => 'Фокусувати текстове поле';

  @override
  String get keybindActionSwitchCommunities => 'Перемикатися між спільнотами';

  @override
  String get keybindActionSwitchChannels => 'Перемикатися між каналами';

  @override
  String get keybindActionHistoryBack =>
      'Перейти до попереднього переглянутого каналу';

  @override
  String get keybindActionHistoryForward =>
      'Перейти до наступного переглянутого каналу';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Переходити між непрочитаними каналами';

  @override
  String get keybindActionJumpMentionChannels =>
      'Переходити між непрочитаними каналами зі згадками';

  @override
  String get keybindActionJumpCurrentCall => 'Перейти до поточного дзвінка';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Перемикатися між останньою спільнотою та приватними чатами';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Перейти до попередньої спільноти або приватних чатів';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Перейти до наступної спільноти або приватних чатів';

  @override
  String get keybindActionGoToDms => 'Перейти до особистих повідомлень';

  @override
  String get keybindActionGoToFirstCommunity => 'Перейти до першої спільноти';

  @override
  String get keybindActionGoToSecondCommunity => 'Перейти до другої спільноти';

  @override
  String get keybindActionGoToThirdCommunity => 'Перейти до третьої спільноти';

  @override
  String get keybindActionGoToFourthCommunity =>
      'Перейти до четвертої спільноти';

  @override
  String get keybindActionGoToFifthCommunity => 'Перейти до п\'ятої спільноти';

  @override
  String get keybindActionGoToSixthCommunity => 'Перейти до шостої спільноти';

  @override
  String get keybindActionGoToSeventhCommunity => 'Перейти до сьомої спільноти';

  @override
  String get keybindActionGoToEighthCommunity => 'Перейти до восьмої спільноти';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Відкрити/закрити швидкий перемикач';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Створити спільноту або приєднатися до неї';

  @override
  String get keybindActionStartDragAndDrop => 'Почати перетягування';

  @override
  String get keybindActionMove => 'Перемістити';

  @override
  String get keybindActionDropItem => 'Відпустити елемент';

  @override
  String get keybindActionCancel => 'Скасувати';

  @override
  String get keybindActionMarkCommunityRead =>
      'Позначити спільноту як прочитану';

  @override
  String get keybindActionMarkChannelRead => 'Позначити канал як прочитаний';

  @override
  String get keybindActionStartGroupDm => 'Створити груповий чат';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Перемкнути закріплені повідомлення';

  @override
  String get keybindActionToggleInbox => 'Перемкнути вхідні';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Позначити верхній канал у вхідних як прочитаний';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Позначити всі канали у вхідних як прочитані';

  @override
  String get keybindActionToggleMemberList =>
      'Перемкнути список учасників або голосовий чат';

  @override
  String get keybindActionToggleEmojiPicker => 'Відкрити/закрити панель емоджі';

  @override
  String get keybindActionToggleGifPicker => 'Відкрити/закрити панель GIF';

  @override
  String get keybindActionToggleStickerPicker => 'Перемкнути панель стікерів';

  @override
  String get keybindActionScrollChatUp => 'Прокрутити чат угору';

  @override
  String get keybindActionScrollChatDown => 'Прокрутити чат униз';

  @override
  String get keybindActionJumpOldestUnread =>
      'Перейти до найстарішого непрочитаного повідомлення';

  @override
  String get keybindActionFocusComposer => 'Фокусувати текстове поле';

  @override
  String get keybindActionUploadFile => 'Завантажити файл';

  @override
  String get keybindActionCopyChannelLink => 'Копіювати посилання на канал';

  @override
  String get keybindActionToggleSavedMedia => 'Перемкнути збережені медіа';

  @override
  String get keybindActionSendVoiceMessage => 'Надіслати голосове повідомлення';

  @override
  String get keybindActionAnswerCall => 'Відповісти на вхідний дзвінок';

  @override
  String get keybindActionDeclineCall => 'Відхилити вхідний дзвінок';

  @override
  String get keybindActionStartDmCall =>
      'Почати дзвінок у приватному або груповому чаті';

  @override
  String get keybindActionToggleSoundboard =>
      'Увімкнути/вимкнути звукову панель';

  @override
  String get keybindActionToggleCompactCallView =>
      'Розгорнути або згорнути компактний вигляд дзвінка';

  @override
  String get keybindActionPushToTalkPriority => 'Натисни і говори (пріоритет)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Пріоритет голосової активності';

  @override
  String get keybindActionOpenHelp => 'Відкрити довідку';

  @override
  String get keybindActionSearchMessages => 'Пошук повідомлень';

  @override
  String get keybindActionOpenContextMenu => 'Відкрити контекстне меню';

  @override
  String get keybindActionOpenSettings => 'Відкрийте налаштування';

  @override
  String get keybindActionOpenThemeStudio =>
      'Відкрити спливаюче вікно студії тем';

  @override
  String get keybindActionZoomIn => 'Збільшити масштаб';

  @override
  String get keybindActionZoomOut => 'Зменшити масштаб';

  @override
  String get keybindActionZoomReset => 'Скинути масштаб';

  @override
  String get clipboardPasteFailed =>
      'Не вдалося вставити. Буфер обміну порожній або заблокований для цього застосунку.';

  @override
  String get homeQuickActionDms => 'Особисті';

  @override
  String get assistantNeedsLogin => 'Open the app and sign in first.';

  @override
  String get assistantNotInVoice => 'Ви не в розмові.';

  @override
  String get assistantNotFound => 'Couldn\'t find that.';

  @override
  String get assistantDmsDisabled =>
      'Особисті повідомлення вимкнено в цьому екземплярі.';

  @override
  String get assistantFailed => 'Couldn\'t complete that.';

  @override
  String get assistantOkMuted => 'Мікрофон вимкнено.';

  @override
  String get assistantOkUnmuted => 'Мікрофон увімкнено.';

  @override
  String get assistantOkLeftVoice => 'Ви вийшли з голосового каналу.';

  @override
  String get assistantOkJoinedVoice => 'Підключаюся до голосового каналу.';

  @override
  String get assistantOkStartedCall => 'Починаю дзвінок.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Статус змінено на «$status».';
  }

  @override
  String get assistantOkOpened => 'Opening the app.';

  @override
  String get assistantOkMessageSent => 'Повідомлення надіслано.';

  @override
  String get assistantOkCustomStatusSet => 'Власний статус оновлено.';

  @override
  String get assistantOkCustomStatusCleared => 'Власний статус очищено.';

  @override
  String get guildNavbarAnnouncementChannel => 'Канал оголошень';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Публікуйте оновлення, на які інші спільноти можуть підписуватися у своїх каналах';

  @override
  String get channelDetailsAnnouncementChannel => 'Канал оголошень';

  @override
  String get channelSettingsAnnouncementChannel => 'Канал оголошень';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Дозволяє іншим спільнотам підписуватися на цей канал і отримувати копії ваших публікацій.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Більше не бути каналом оголошень?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count каналу підписані на цей канал. Якщо перетворити його на текстовий канал, ці підписки буде скасовано.',
      many:
          '$count каналів підписані на цей канал. Якщо перетворити його на текстовий канал, ці підписки буде скасовано.',
      few:
          '$count канали підписані на цей канал. Якщо перетворити його на текстовий канал, ці підписки буде скасовано.',
      one:
          '$count канал підписаний на цей канал. Якщо перетворити його на текстовий канал, цю підписку буде скасовано.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Якщо перетворити цей канал на текстовий, усі підписки інших каналів на нього буде скасовано.';

  @override
  String get channelSettingsConvertChannel => 'Перетворити';

  @override
  String get channelSettingsConvertFailed => 'Не вдалося перетворити цей канал';

  @override
  String get channelSettingsChannelHasFollowers =>
      'На цей канал досі підписані інші канали. Скасуйте ці підписки, перш ніж перетворювати канал.';

  @override
  String get channelMenuFollow => 'Підписатися на канал';

  @override
  String get channelFollowTitle => 'Підписатися на цей канал';

  @override
  String get channelFollowBody =>
      'Виберіть, куди надсилатимуться опубліковані повідомлення. Ви можете будь-коли скасувати підписку в налаштуваннях спільноти → Вебхуки.';

  @override
  String get channelFollowCommunity => 'Спільнота';

  @override
  String get channelFollowChannel => 'Канал';

  @override
  String get channelFollowAgeWarning =>
      'Це канал з обмеженим доступом за віком. Оновлення можуть надходити лише до каналів з обмеженим доступом за віком.';

  @override
  String get channelFollowContentWarning =>
      'Цей канал має попередження про вміст. Оновлення можна надсилати лише до каналів із попередженням про вміст або обмеженням за віком.';

  @override
  String get channelFollowHiddenHint =>
      'Спільноти та канали, де ви не можете керувати вебхуками, приховані.';

  @override
  String get channelFollowEmpty =>
      'Ви не можете керувати веб-хуками в жодній спільноті. Попросіть адміністратора підписатися на цей канал.';

  @override
  String get channelFollowSubmit => 'Підписатися';

  @override
  String get channelFollowFailed => 'Не вдалося підписатися на цей канал.';

  @override
  String get channelFollowSuccessTitle => 'Оновлення вже в дорозі!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Повідомлення, опубліковані в $sourceName, відображатимуться в #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Зрозуміло!';

  @override
  String get channelFollowBarrier =>
      'Підпишіться, щоб отримувати ці оголошення в обраному вами каналі.';

  @override
  String get channelHeaderFollow => 'Підписатися на канал';

  @override
  String get chatMessagePublish => 'Опублікувати';

  @override
  String get chatMessagePublished => 'Опубліковано';

  @override
  String get chatMessagePublishConfirmTitle => 'Опублікувати повідомлення?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Це надішле копію до кожного каналу, який підписаний на цей.';

  @override
  String get chatMessagePublishedToast => 'Повідомлення опубліковано';

  @override
  String get chatMessageAlreadyPublished => 'Це повідомлення вже опубліковано.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Не вдалося опублікувати це повідомлення';

  @override
  String get chatMessagePublishFailedBody =>
      'Щось пішло не так. Спробуйте ще раз за мить.';

  @override
  String get chatMessagePublishLimitTitle => 'Пригальмуйте';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Ви зможете опублікувати знову через $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Ви надто швидко публікуєте повідомлення. Спробуйте ще раз за мить.';

  @override
  String get chatMessageDeletePublished =>
      'Це також видалить копії, надіслані в канали, підписані на цей канал.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Редагувати опубліковане повідомлення?';

  @override
  String get chatMessageEditPublishedBody =>
      'Це оновить копії, надіслані в канали, підписані на цей канал.';

  @override
  String get chatMessageEditPublishedSave => 'Зберегти';

  @override
  String get chatMessageEditLimitTitle => 'Пригальмуйте';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Ви зможете знову редагувати це опубліковане повідомлення через $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Ви редагуєте це опубліковане повідомлення надто швидко. Спробуйте ще раз за мить.';

  @override
  String get chatMessageOriginalDeleted =>
      '[Оригінальне повідомлення видалено]';

  @override
  String get userTagCommunity => 'Спільнота';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username підписав(-ла) цей канал на $source. Повідомлення, опубліковані там, з’являтимуться тут.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username підписав(-ла) цей канал на $source.';
  }

  @override
  String get publishNudgeNotSent => 'Ще не надіслано підписникам.';

  @override
  String get publishNudgeHideForever => 'Більше не показувати';

  @override
  String get publishNudgeDismiss => 'Закрити';

  @override
  String get channelSettingsFollowedChannels => 'Канали, на які підписано';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Канали оголошень, на які підписаний цей канал. Скасуйте підписку, щоб припинити отримувати копії.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Канали оголошень, на які підписано канали цієї спільноти.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'З $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Оновлення призупинено, оскільки вихідний канал більше недоступний.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Скасувати підписку на $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Цей канал перестане отримувати копії з того каналу оголошень.';

  @override
  String get channelSettingsUnfollow => 'Скасувати підписку';

  @override
  String get crosspostCommunityTitle => 'Спільнота';

  @override
  String get crosspostGoToCommunity => 'Перейти до спільноти';

  @override
  String get crosspostJoinCommunity => 'Приєднатися до спільноти';

  @override
  String get crosspostSourceFailed =>
      'Не вдалося завантажити цю спільноту. Спробуйте ще раз за мить.';

  @override
  String crosspostMembers(int count) {
    return 'Учасників: $count';
  }

  @override
  String crosspostOnline(int count) {
    return 'Онлайн: $count';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилини',
      many: '$count хвилин',
      few: '$count хвилини',
      one: '$count хвилина',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунди',
      many: '$count секунд',
      few: '$count секунди',
      one: '$count секунда',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Непідтримуваний тип каналу';

  @override
  String get channelUnsupportedBody =>
      'Ця версія програми не підтримує цей тип каналу.';

  @override
  String get channelDetailsUnsupportedChannel => 'Непідтримуваний канал';

  @override
  String get forumChannelTypeForum => 'Форум';

  @override
  String get forumChannelTypeForumDescription =>
      'Дописи, упорядковані за темами та тегами';

  @override
  String get forumChannelTypeMedia => 'Медіа';

  @override
  String get forumChannelTypeMediaDescription =>
      'Дописи із зображеннями та відео';

  @override
  String get forumNewPost => 'Новий допис';

  @override
  String get forumNewMediaPost => 'Новий медіадопис';

  @override
  String get forumSearchPosts => 'Шукати дописи';

  @override
  String get forumViewOptions => 'Сортування та вигляд';

  @override
  String get forumSearchIndexing =>
      'Пошук для цієї спільноти ще готується. Дописи з\'являться тут, щойно він буде готовий.';

  @override
  String get forumNoPosts => 'Ще немає дописів';

  @override
  String get forumNoPostsHint => 'Будьте першими, хто розпочне тут розмову.';

  @override
  String get forumNoSearchResults =>
      'Немає дописів, які відповідають вашому пошуку';

  @override
  String get forumNoSearchResultsHint =>
      'Спробуйте інші слова або очистіть фільтр тегів.';

  @override
  String get forumCreateFirstPost => 'Створіть перший допис';

  @override
  String get forumOlderPosts => 'Старіші дописи';

  @override
  String get forumPostsLoadFailed => 'Не вдалося завантажити дописи.';

  @override
  String get forumRetry => 'Спробувати ще раз';

  @override
  String get forumPostPinned => 'Закріплено';

  @override
  String get forumPostLocked => 'Заблоковано';

  @override
  String get forumPostArchived => 'Архівовано';

  @override
  String get forumPostNewBadge => 'Нове';

  @override
  String get forumPostStarterDeleted => 'Початкове повідомлення видалено.';

  @override
  String get forumPostBlockedAuthor =>
      'Допис від заблокованого вами користувача';

  @override
  String get threadBlockedAuthor => 'Гілка від заблокованого вами користувача';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нових повідомлень',
      one: '$count нове повідомлення',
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
  String get forumPostReact => 'Додати стандартну реакцію';

  @override
  String get forumOpenPost => 'Відкрити допис';

  @override
  String get forumEditTags => 'Редагувати теги';

  @override
  String get forumSaveTags => 'Зберегти теги';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Виберіть не більше $count тегу.',
      many: 'Виберіть не більше $count тегів.',
      few: 'Виберіть не більше $count тегів.',
      one: 'Виберіть не більше $count тегу.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Закріпити допис';

  @override
  String get forumUnpinPost => 'Відкріпити допис';

  @override
  String get forumMarkPostRead => 'Позначити як прочитане';

  @override
  String get forumReportPost => 'Поскаржитися на допис';

  @override
  String get forumCopyPostLink => 'Копіювати посилання';

  @override
  String get forumPostGuidelines => 'Правила публікації';

  @override
  String get forumGuidelinesPlaceholder =>
      'Розкажіть, що тут публікувати і як це робити.';

  @override
  String get forumPostTitle => 'Назва';

  @override
  String get forumPostMessage => 'Повідомлення';

  @override
  String get forumPostMessagePlaceholder =>
      'Напишіть перше повідомлення свого допису';

  @override
  String get forumPostMediaPlaceholder => 'Додайте підпис';

  @override
  String get forumPostTags => 'Теги';

  @override
  String get forumPostTagsRequired => 'Теги (обов\'язково)';

  @override
  String get forumPostAddMedia => 'Додати медіа';

  @override
  String get forumPostAddFile => 'Додати файл';

  @override
  String get forumPostRemoveAttachment => 'Видалити вкладення';

  @override
  String get forumPostSubmit => 'Опублікувати';

  @override
  String get forumPostTitleRequired => 'Дайте своєму допису назву.';

  @override
  String get forumPostMediaRequired =>
      'Додайте хоча б одне зображення або відео, щоб опублікувати тут.';

  @override
  String get forumPostContentRequired =>
      'Напишіть повідомлення або додайте файл.';

  @override
  String get forumSortLatestActivity => 'Нещодавно активні';

  @override
  String get forumSortCreationTime => 'Дата публікації';

  @override
  String get forumLayoutList => 'Список';

  @override
  String get forumLayoutGallery => 'Галерея';

  @override
  String get forumNewPostsUnread => 'Позначати нові дописи як непрочитані';

  @override
  String get forumNewPostsUnreadDescription =>
      'Позначати цей канал непрочитаним, коли хтось створює допис.';

  @override
  String get forumPostSlowmode => 'Повільний режим для дописів';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Інтервал між створенням дописів. Учасники з дозволом «$bypassSlowmodePermissionLabel» можуть його обходити.';
  }

  @override
  String get forumMessageSlowmode => 'Повільний режим повідомлень у дописах';

  @override
  String get forumMessageSlowmodeDescription =>
      'Повільний режим, що застосовується до повідомлень у нових дописах.';

  @override
  String get forumDefaultAutoArchive => 'Приховувати після неактивності';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Нові дописи архівуються після такого періоду без активності.';

  @override
  String get forumDefaultReaction => 'Реакція за замовчуванням';

  @override
  String get forumSetDefaultReaction => 'Виберіть емоджі';

  @override
  String get forumChangeDefaultReaction => 'Змінити';

  @override
  String get forumRemoveDefaultReaction => 'Видалити';

  @override
  String get forumDefaultSortOrder => 'Порядок сортування за замовчуванням';

  @override
  String get forumDefaultLayout => 'Макет за замовчуванням';

  @override
  String get forumTagMatchSetting => 'Фільтр за тегами';

  @override
  String get forumTagMatchSome => 'Збіг із будь-яким вибраним тегом';

  @override
  String get forumTagMatchAll => 'Збіг з усіма вибраними тегами';

  @override
  String get forumRequireTag => 'Вимагати теги';

  @override
  String get forumRequireTagDescription =>
      'Під час створення допису потрібно вибрати хоча б один тег.';

  @override
  String get forumHideMediaDownloads =>
      'Приховувати параметри завантаження медіафайлів';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Приховати завантаження, відкриття в браузері та копіювання посилання для зображень і відео в дописах.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Теги ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Теги допомагають знаходити й фільтрувати дописи. Модеровані теги можуть додавати лише модератори.';

  @override
  String get forumCreateTag => 'Створити тег';

  @override
  String get forumEditTag => 'Редагувати тег';

  @override
  String get forumSaveTag => 'Зберегти тег';

  @override
  String get forumDeleteTag => 'Видалити тег';

  @override
  String get forumTagName => 'Назва тегу';

  @override
  String get forumTagEmoji => 'Емоджі';

  @override
  String get forumTagRemoveEmoji => 'Видалити емоджі';

  @override
  String get forumTagModerated => 'Лише модератори можуть додавати';

  @override
  String get forumTagModeratedDescription =>
      'Додавати або знімати цей тег можуть лише учасники, які мають право керувати гілками.';

  @override
  String get forumTagModeratedBadge => 'Модерований';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Ви зможете опублікувати знову через $seconds секунди.',
      many: 'Ви зможете опублікувати знову через $seconds секунд.',
      few: 'Ви зможете опублікувати знову через $seconds секунди.',
      one: 'Ви зможете опублікувати знову через $seconds секунду.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Почати в режимі P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Аудіо та відео передаються безпосередньо між учасниками, із меншою затримкою. Інші учасники бачать вашу IP-адресу. Взяти участь можуть до $maxParticipants осіб. Хто не може під\'єднатися безпосередньо, не зможе взяти участь, доки хтось не перемкне дзвінок на стандартний.';
  }

  @override
  String get voiceP2pStartConfirm => 'Розпочати в режимі P2P';

  @override
  String get voiceP2pStartStandard => 'Розпочати стандартний дзвінок';

  @override
  String get voiceP2pJoinTitle => 'Приєднатися до P2P-дзвінка?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Цей дзвінок з\'єднує учасників безпосередньо. Інші учасники бачать вашу IP-адресу. Взяти участь можуть до $maxParticipants осіб. Якщо ви не можете під\'єднатися безпосередньо, то не зможете взяти участь, доки хтось не перемкне дзвінок на стандартний.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Цей канал дозволяє лише P2P-дзвінки. Учасники з\'єднуються безпосередньо й бачать вашу IP-адресу. Взяти участь можуть до $maxParticipants осіб. Якщо ви не можете під\'єднатися безпосередньо, то не зможете взяти участь.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Приєднатися';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Більше не питати, завжди погоджуватися';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Завжди погоджуватися на P2P-дзвінки';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Приєднуватися до P2P-дзвінків без запиту. Інші учасники бачать вашу IP-адресу.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Пряме з\'єднання. Медіадані зашифровано між учасниками.';

  @override
  String get voiceP2pSwitchToStandard => 'Перейти до звичайного дзвінка';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Усі учасники перейдуть на стандартний дзвінок через сервер.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Не вдалося встановити пряме з\'єднання. Вийдіть із дзвінка або перемкніть усіх на стандартний дзвінок.';

  @override
  String get voiceP2pUnavailableError => 'P2P-дзвінки зараз недоступні.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Це P2P-дзвінок, і для приєднання потрібна ваша згода.';

  @override
  String get voiceChannelFullError => 'Цей дзвінок заповнений.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Демонстрація екрана з цього пристрою недоступна в P2P-дзвінках.';

  @override
  String get channelMenuJoinP2p => 'Розпочати P2P-дзвінок';

  @override
  String get channelSettingsRtcP2pLabel => 'Лише P2P-дзвінки';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Учасники з\'єднуються безпосередньо й бачать IP-адреси одне одного. Перед приєднанням кожен має дати згоду. Взяти участь можуть до $maxParticipants осіб.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Не вдається з\'єднатися безпосередньо з $name';
  }

  @override
  String get favoritesRenameCategory => 'Перейменувати категорію';

  @override
  String get friendAcceptFailedTitle =>
      'Не вдалося прийняти запит на додавання в друзі';

  @override
  String get friendAcceptUnavailable =>
      'Цей запит на додавання в друзі більше недоступний. Оновіть дані та спробуйте ще раз.';

  @override
  String get friendAcceptClaimToAccept =>
      'Завершіть реєстрацію, щоб приймати запити на додавання в друзі.';

  @override
  String get friendAcceptFailedMessage =>
      'Не вдалося прийняти запит на додавання в друзі. Спробуйте ще раз.';

  @override
  String get friendCancelFailedTitle =>
      'Не вдалося скасувати запит на додавання в друзі';

  @override
  String get friendIgnoreFailedTitle =>
      'Не вдалося проігнорувати запит на додавання в друзі';

  @override
  String get friendIgnoreFailedMessage =>
      'Не вдалося проігнорувати запит на додавання в друзі. Спробуйте ще раз.';

  @override
  String get friendRemoveFailedTitle => 'Не вдалося видалити друга';

  @override
  String get friendRemoveFailedMessage =>
      'Не вдалося видалити цього друга. Спробуйте ще раз.';

  @override
  String get userBlockFailedTitle => 'Не вдалося заблокувати користувача';

  @override
  String get userBlockSystemAccount =>
      'Цей обліковий запис не можна заблокувати.';

  @override
  String get userBlockFailedMessage =>
      'Не вдалося заблокувати цього користувача. Спробуйте ще раз.';

  @override
  String get userUnblockFailedTitle => 'Не вдалося розблокувати користувача';

  @override
  String get userUnblockFailedMessage =>
      'Не вдалося розблокувати цього користувача. Спробуйте ще раз.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Скасувати запит на додавання в друзі до $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Щось пішло не так';

  @override
  String get errorUnexpectedTryAgain =>
      'Сталася неочікувана помилка. Спробуйте ще раз.';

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
  String get errorMessagingPausedTitle => 'Надсилання повідомлень призупинено';

  @override
  String get errorMessagingPausedMessage =>
      'Надсилання повідомлень у вашому обліковому записі призупинено. Перевірте електронну пошту: щоб продовжити, потрібен лише один простий крок.';

  @override
  String get errorFeatureDisabledTitle => 'Функцію тимчасово вимкнено';

  @override
  String get errorFeatureDisabledMessage =>
      'Цю функцію призупинено. Спробуйте пізніше.';

  @override
  String get dmErrorStartConversationTitle => 'Не вдалося розпочати цю розмову';

  @override
  String get dmErrorCannotMessageMessage =>
      'Можливо, ця людина не приймає від вас повідомлення або ви більше не перебуваєте в одній спільноті.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Цього користувача більше не існує. Оновіть дані та спробуйте ще раз.';

  @override
  String get dmErrorClaimMessage =>
      'Щоб розпочати особисте листування, потрібно зареєструвати свій обліковий запис.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Щоб розпочати особисте листування, потрібно підтвердити свою електронну адресу.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'У цій групі забагато людей';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Ви додали більше людей, ніж дозволено в груповому чаті. Видаліть кількох і спробуйте ще раз.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Ви досягли ліміту групових чатів';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'У вас або в когось із тих, кого ви додаєте, уже відкрито максимальну кількість групових чатів. Вийдіть з одного й спробуйте ще раз.';

  @override
  String get groupDmAddFailedTitle => 'Не вдалося додати до групи';

  @override
  String get groupDmInviteFailedTitle =>
      'Не вдалося створити посилання-запрошення';

  @override
  String get dmCloseFailedTitle => 'Не вдалося закрити приватний чат';

  @override
  String get groupDmLeaveFailedTitle => 'Не вдалося вийти з групи';

  @override
  String get inviteJoinFailedTitle => 'Не вдалося приєднатися до спільноти';

  @override
  String get inviteErrorPausedMessage =>
      'Адміністратори призупинили запрошення, тому зараз приєднатися не можна.';

  @override
  String get inviteErrorAtCapacityTitle => 'Спільнота заповнена';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Ця спільнота досягла максимальної кількості учасників і наразі не приймає нових.';

  @override
  String get inviteErrorPresenceTitle => 'Потрібне підключення до шлюзу';

  @override
  String get inviteErrorPresenceMessage =>
      'Для тимчасових запрошень потрібне активне з\'єднання. Перевірте своє та спробуйте ще раз.';

  @override
  String get inviteErrorBannedTitle => 'Вас заблоковано';

  @override
  String get inviteErrorBannedMessage =>
      'Вас заблоковано в цій спільноті, тому ви не можете приєднатися.';

  @override
  String get inviteErrorIpBannedTitle => 'Вашу IP-адресу заблоковано';

  @override
  String get inviteErrorIpBannedMessage =>
      'Вашу IP-адресу заблоковано в цій спільноті, і ви не можете приєднатися.';

  @override
  String get inviteErrorClaimTitle => 'Потрібна перевірка облікового запису';

  @override
  String get inviteErrorClaimMessage =>
      'Спершу додайте електронну пошту та пароль до свого облікового запису.';

  @override
  String get leaveCommunityFailedTitle => 'Не вдалося вийти зі спільноти';

  @override
  String get leaveCommunityFailedMessage =>
      'Не вдалося вийти зараз. Спробуйте ще раз за мить.';

  @override
  String get chatSendFailedTitle => 'Ваше повідомлення не надіслано';

  @override
  String get chatSendFailedMessage =>
      'Спробуйте надіслати повідомлення ще раз.';

  @override
  String get chatSendTooQuickTitle => 'Ви надто швидко надсилаєте повідомлення';

  @override
  String get chatRateLimitedMessage =>
      'Пригальмуйте. Зачекайте трохи, перш ніж повторити спробу.';

  @override
  String get chatMatureContentTitle => 'Контент для дорослих заборонено';

  @override
  String get chatMatureContentGuildMessage =>
      'Цей канал не позначено як такий, що містить контент для дорослих. Контент для дорослих можна надсилати лише в канали, позначені як такі, що містять контент для дорослих. За потреби попросіть модератора оновити цей канал.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Ви або особа, з якою ви спілкуєтеся, вирішили блокувати чутливі медіафайли в особистих повідомленнях. Кожен із вас може змінити це в розділі $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Ця група не позначена як така, що містить контент для дорослих. Власник групи може ввімкнути контент для дорослих у налаштуваннях групи, якщо всі учасники групи старші 18 років.';

  @override
  String get chatFileTooLargeTitle => 'Розмір файлу завеликий';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Один або кілька файлів, які ви намагаєтеся завантажити, перевищують максимальний розмір $maxSize на файл.';
  }

  @override
  String get chatHeavyTitle => 'Ого, це забагато';

  @override
  String get chatReactionsHeavyMessage =>
      'Це дуже «важке» повідомлення. Деякі реакції потрібно видалити, перш ніж ви зможете додати нові.';

  @override
  String get chatReactionTimedOut =>
      'Ви не можете додавати нові реакції, поки діє тайм-аут.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлу',
      many: '$count файлів',
      few: '$count файлів',
      one: '$count файлу',
    );
    return 'За раз можна завантажити не більше $_temp0. Спробуйте ще раз із меншою кількістю файлів.';
  }

  @override
  String get chatEditTooQuickTitle => 'Ви надто швидко редагуєте повідомлення';

  @override
  String get chatEditFailedMessage =>
      'Спробуйте відредагувати повідомлення ще раз.';

  @override
  String get chatDeleteTooQuickTitle =>
      'Ви надто швидко видаляєте повідомлення';

  @override
  String get chatDeleteTooQuickMessage =>
      'Зачекайте мить, перш ніж видаляти інші повідомлення.';

  @override
  String get chatDeleteFailedTitle => 'Не вдалося видалити повідомлення';

  @override
  String get chatDeleteFailedMessage =>
      'Спробуйте видалити це повідомлення ще раз.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Не вдалося видалити вкладення';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Спробуйте видалити це вкладення ще раз.';

  @override
  String get chatAltTextFailedTitle =>
      'Не вдалося оновити альтернативний текст';

  @override
  String get chatAltTextUnknownMessage => 'Цього повідомлення більше не існує.';

  @override
  String get chatAltTextNoPermission =>
      'Ви не можете редагувати це повідомлення.';

  @override
  String get chatAltTextUnavailable =>
      'Редагування тимчасово недоступне. Спробуйте пізніше.';

  @override
  String get chatAltTextFailedMessage =>
      'Не вдалося оновити альтернативний текст. Спробуйте ще раз.';

  @override
  String get chatPinFailedTitle => 'Не вдалося закріпити повідомлення';

  @override
  String get chatUnpinFailedTitle => 'Не вдалося відкріпити повідомлення';

  @override
  String get chatPinFailedMessage => 'Щось пішло не так. Спробуйте пізніше.';

  @override
  String get chatPinBlockedMessage =>
      'Зараз ви не можете взаємодіяти з цим користувачем.';

  @override
  String get bookmarkLimitTitle => 'Досягнуто ліміту закладок';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count закладки',
      many: '$count закладок',
      few: '$count закладки',
      one: '$count закладка',
    );
    return 'У вас уже $_temp0. Видаліть одну, щоб додати нову.';
  }

  @override
  String get savedMediaLimitTitle => 'Досягнуто ліміту збережених медіа';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count збереженого медіафайлу',
      many: '$count збережених медіафайлів',
      few: '$count збережені медіафайли',
      one: '$count збережений медіафайл',
    );
    return 'Ви досягли ліміту в $_temp0. Видаліть один, щоб додати новий.';
  }

  @override
  String get errorContentBlockedTitle => 'Вміст заблоковано';

  @override
  String get errorContentBlockedMessage =>
      'Вашу дію не вдалося виконати, оскільки її позначено нашими системами безпеки. Якщо ви вважаєте, що це помилка, зверніться до служби підтримки.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Вашу дію не вдалося виконати, оскільки її позначено нашими системами безпеки. Якщо ви вважаєте, що це помилка, зверніться до адміністраторів цього екземпляра.';

  @override
  String get channelDeletedToast => 'Канал видалено';

  @override
  String get categoryDeletedToast => 'Категорію видалено';

  @override
  String get channelDeleteNoPermissionTitle => 'Ви не можете це видалити';

  @override
  String get channelDeleteNoPermissionChannel =>
      'У вас немає дозволу на видалення цього каналу.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'У вас немає дозволу на видалення цієї категорії.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Уже видалено';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Цього каналу більше не існує. Можливо, його вже було видалено.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Ця категорія більше не існує. Можливо, її вже було видалено.';

  @override
  String get channelDeleteFailedChannelTitle => 'Не вдалося видалити цей канал';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Не вдалося видалити цю категорію';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Не вдалося оновити дозволи каналу';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Не вдалося зберегти налаштування каналу';

  @override
  String get emojiSlotsFullTitle => 'Немає вільних слотів для емоджі';

  @override
  String get stickerSlotsFullTitle => 'Немає доступних слотів для стікерів';

  @override
  String get emojiSomeFailedMessage =>
      'Перегляньте ці файли та спробуйте ще раз із меншими або простішими зображеннями.';

  @override
  String get emojiNameInvalidCharacters =>
      'Назви емоджі можуть містити лише літери, цифри та символи підкреслення.';

  @override
  String get emojiErrorGoneTitle => 'Цього емоджі більше не існує';

  @override
  String get emojiRenameGoneMessage =>
      'Можливо, його було видалено. Назву повернуто до попередньої.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Ви не можете перейменувати цей емоджі';

  @override
  String get emojiRenameNoPermissionMessage =>
      'У вас немає дозволу перейменовувати цей емоджі. Назву було повернено до попередньої.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Зачекайте трохи й спробуйте перейменувати ще раз.';

  @override
  String get emojiRenameFailedMessage =>
      'Назву було повернено до попередньої. Спробуйте ще раз за мить.';

  @override
  String get emojiDeleteGoneMessage => 'Схоже, його вже видалено.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Ви не можете видалити цей емоджі';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'У вас немає дозволу на видалення цього емоджі.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Зачекайте трохи й спробуйте видалити ще раз.';

  @override
  String get stickerTooLargeTitle => 'Стікер завеликий';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Служба завантаження відхилила цей стікер, оскільки він більший за $maxSize. Спробуйте менший файл, простіше зображення або коротшу анімацію.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Щось пішло не так під час підготовки цього стікера. Спробуйте інший файл або повторіть спробу пізніше.';

  @override
  String get stickerUpdateFailedTitle => 'Не вдалося оновити цей стікер';

  @override
  String get moderationTimeoutFailed =>
      'Не вдалося застосувати тайм-аут до учасника. Спробуйте ще раз.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Не вдалося зняти тайм-аут. Спробуйте ще раз.';

  @override
  String get moderationKickFailed =>
      'Не вдалося вигнати учасника. Спробуйте ще раз.';

  @override
  String get moderationBanFailed =>
      'Не вдалося заблокувати учасника. Спробуйте ще раз.';

  @override
  String get transferOwnershipFailedTitle =>
      'Не вдалося передати права власності';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Зараз не вдалося передати власність користувачеві $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Не вдалося скасувати блокування';

  @override
  String get voiceModerationNoPermissionTitle => 'Ви не можете цього зробити';

  @override
  String get voiceModerationNoPermissionMessage =>
      'У вас немає дозволу виконувати цю дію щодо цього учасника.';

  @override
  String get voiceModerationLeftTitle => 'Учасника вже немає в дзвінку';

  @override
  String get voiceModerationLeftMessage =>
      'Цей учасник більше не підключений до голосового чату.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Учасника не знайдено';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Цього учасника більше немає в спільноті. Оновіть дані та спробуйте ще раз.';

  @override
  String get voiceJoinTimedOut =>
      'Ви не можете приєднатися, поки діє тайм-аут.';

  @override
  String get voiceJoinClaimAccount =>
      'Зареєструйте обліковий запис, щоб приєднатися до цього голосового каналу.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Зареєструйте свій обліковий запис, щоб починати дзвінки 1:1 або приєднуватися до них.';

  @override
  String get voiceJoinUserLimit =>
      'Цей голосовий канал досяг ліміту користувачів. Спробуйте пізніше або приєднайтеся до іншого каналу.';

  @override
  String get voiceJoinConnectionLimit =>
      'Ви досягли ліміту підключень для цього голосового каналу.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Цей голосовий канал більше недоступний.';

  @override
  String get avatarUploadFailedTitle => 'Не вдалося завантажити аватар';

  @override
  String get bannerUploadFailedTitle => 'Не вдалося завантажити банер';

  @override
  String get animatedImageUseStatic =>
      'Натомість завантажте статичне зображення.';

  @override
  String get passkeyDeleteFailedTitle => 'Не вдалося видалити ключ доступу';

  @override
  String get premiumPaymentsUnavailableTitle => 'Платежі недоступні';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Платежі тимчасово недоступні. Спробуйте ще раз трохи згодом.';

  @override
  String get premiumNoSubscriptionTitle => 'Немає активної підписки';

  @override
  String get premiumNoSubscriptionMessage =>
      'На цьому обліковому записі не знайдено активної підписки. Оновіть дані та спробуйте ще раз.';

  @override
  String get premiumAlreadyCancelingTitle => 'Скасування вже заплановано';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Скасування вашої підписки вже заплановано на кінець платіжного періоду.';

  @override
  String get premiumNotCancelingTitle => 'Скасування підписки не заплановано';

  @override
  String get premiumNotCancelingMessage =>
      'Ваша підписка не налаштована на скасування, тому поновлювати нічого.';

  @override
  String get premiumCancelFailedTitle => 'Не вдалося скасувати підписку';

  @override
  String get premiumCancelFailedMessage =>
      'Під час скасування підписки сталася помилка. Спробуйте ще раз за мить.';

  @override
  String get premiumReactivateFailedTitle =>
      'Не вдалося повторно активувати підписку';

  @override
  String get premiumReactivateFailedMessage =>
      'Щось пішло не так під час повторної активації підписки. Спробуйте ще раз за мить.';

  @override
  String get premiumRefundConfirmTitle => 'Повернути кошти за останню покупку?';

  @override
  String get premiumRefundConfirmBody =>
      'Кошти за ваш останній рахунок буде повернено, а пов\'язану з ним підписку скасовано. Наступні 30 днів ви не зможете самостійно повернути кошти ще раз.';

  @override
  String get premiumRefundConfirm => 'Повернути кошти за покупку';

  @override
  String get premiumRefundIssuedToast =>
      'Повернення коштів оформлено. Кошти можуть надійти протягом кількох робочих днів.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Період повернення коштів минув';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Термін повернення коштів за вашу останню покупку минув. З питань оплати зверніться до служби підтримки.';

  @override
  String get premiumRefundCooldownTitle => 'Ви нещодавно повертали кошти';

  @override
  String get premiumRefundCooldownMessage =>
      'Ви вже нещодавно скористалися самостійним поверненням коштів. Ви зможете повернути кошти знову після завершення періоду очікування.';

  @override
  String get premiumRefundNothingTitle => 'Немає чого повертати';

  @override
  String get premiumRefundNothingMessage =>
      'На цьому обліковому записі не знайдено нещодавніх покупок для відшкодування.';

  @override
  String get premiumRefundFailedTitle =>
      'Не вдалося повернути кошти за цю покупку';

  @override
  String get premiumRefundFailedMessage =>
      'Під час оформлення повернення коштів сталася помилка. Якщо це повториться, зверніться до служби підтримки.';

  @override
  String get premiumVerifyEmailTitle =>
      'Спершу підтвердьте свою електронну пошту';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Щоб придбати $productName, потрібно підтвердити свою електронну адресу.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Оформлення замовлення недоступне';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Оформлення замовлення заблоковано для цього облікового запису. Зверніться до $supportEmail, якщо вам потрібна допомога.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Оформлення замовлення для цього облікового запису заблоковано.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Не вдається підключитися до $domain. Перевірте з\'єднання з інтернетом і спробуйте ще раз.';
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
