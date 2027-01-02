// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class FluxerLocalizationsEl extends FluxerLocalizations {
  FluxerLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get reconnectingTitle => 'Τα θαλασσώσαμε!';

  @override
  String get chatJumpToPresent => 'Μετάβαση στο παρόν';

  @override
  String get chatViewingOlderMessages => 'Βλέπετε παλιότερα μηνύματα';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Μετάβαση στο πρώτο μη αναγνωσμένο μήνυμα';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Σήμανση ως αναγνωσμένου';

  @override
  String get chatNewMessagesBarMarkRead => 'Σήμανση ως αναγνωσμένου';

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

    return '$unreadCountString+ νέα μηνύματα από $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount νέα μηνύματα',
      one: '$unreadCount νέο μήνυμα',
    );
    return '$_temp0 από $compactTime';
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

    return '$unreadCountString+ νέα από $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount νέα',
      one: '$unreadCount νέο',
    );
    return '$_temp0 από $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Κάτι πήγε στραβά με την παρουσία.\nΘα διορθωθεί σε μια στιγμή!';

  @override
  String get gatewayReconnectingToast => 'Επανασύνδεση…';

  @override
  String get gatewayReconnectTryAgain => 'Δοκιμάστε ξανά';

  @override
  String get gatewayConnectedToast => 'Συνδέθηκε';

  @override
  String gatewayOfflineToast(String productName) {
    return 'You\'re offline. $productName reconnects when you\'re back online.';
  }

  @override
  String get sessionExpiredToast =>
      'Η συνεδρία σας έχει λήξει. Παρακαλώ συνδεθείτε ξανά.';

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
    return 'Ο λογαριασμός σας θα διαγραφεί στις $date. Αν συνδεθείτε πριν από τότε, η διαγραφή ακυρώνεται.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Ο λογαριασμός σας έχει προγραμματιστεί για διαγραφή. Αν συνδεθείτε πριν από την ημερομηνία διαγραφής, η διαγραφή ακυρώνεται.';

  @override
  String get accountDeletionImmediateNotice =>
      'Διαγράφουμε τον λογαριασμό σας τώρα. Αν ο λογαριασμός σας έχει διεύθυνση email, θα σας στείλουμε email όταν ολοκληρωθεί.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Διαγράφουμε τον λογαριασμό σας τώρα.';

  @override
  String get accountDisabledNotice =>
      'Ο λογαριασμός σας είναι απενεργοποιημένος. Συνδεθείτε ξανά όποτε θέλετε να τον χρησιμοποιήσετε.';

  @override
  String splashStartupFailed(String error) {
    return 'Αποτυχία εκκίνησης: $error';
  }

  @override
  String get retry => 'Δοκιμάστε ξανά';

  @override
  String get splashConnectionLost => 'Η σύνδεση χάθηκε';

  @override
  String get splashViewOnStatusPage => 'Προβολή στη σελίδα κατάστασης';

  @override
  String get splashConnectionIssuesPrompt => 'Πρόβλημα σύνδεσης;';

  @override
  String get splashStatusPageLink => 'Σελίδα κατάστασης';

  @override
  String get splashReadIncident => 'Διαβάστε το συμβάν';

  @override
  String get splashIncidentHistory => 'Ιστορικό συμβάντων';

  @override
  String get nagbarLearnMore => 'Μάθετε περισσότερα';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Έχει προγραμματιστεί συντήρηση για $localizedTime. Αναμενόμενη διάρκεια: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Πραγματοποιείται συντήρηση. Αναμενόμενη διάρκεια: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Η συντήρηση ολοκληρώθηκε.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Γεια σας $displayName, διεκδικήστε τον λογαριασμό σας για να μην χάσετε την πρόσβαση.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Γεια σου $displayName, επιβεβαίωσε τη διεύθυνση email σου.';
  }

  @override
  String get verificationResendEmail => 'Επανάληψη αποστολής email';

  @override
  String get verificationEmailSent =>
      'Στάλθηκε email επαλήθευσης. Ελέγξτε τα εισερχόμενά σας.';

  @override
  String get verificationEmailRateLimited =>
      'Έχετε ζητήσει πάρα πολλά email επαλήθευσης. Περιμένετε λίγο και δοκιμάστε ξανά.';

  @override
  String get nagbarOpenSettings => 'Άνοιγμα ρυθμίσεων';

  @override
  String get systemPermissionSettingsTitle => 'Ενεργοποίηση άδειας';

  @override
  String get systemPermissionSettingsOpenSettings => 'Άνοιγμα ρυθμίσεων';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return 'Το $productName δεν έχει πρόσβαση στο μικρόφωνό σας. Μπορείτε να το ενεργοποιήσετε στις ρυθμίσεις απορρήτου της συσκευής σας.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return 'Το $productName δεν έχει πρόσβαση στην κάμερά σας. Μπορείτε να την ενεργοποιήσετε στις ρυθμίσεις απορρήτου της συσκευής σας.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return 'Το $productName δεν έχει πρόσβαση στη βιβλιοθήκη φωτογραφιών σας. Μπορείτε να την ενεργοποιήσετε στις ρυθμίσεις απορρήτου της συσκευής σας.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return 'Το $productName δεν έχει άδεια αποστολής ειδοποιήσεων. Μπορείτε να την ενεργοποιήσετε στις ρυθμίσεις της συσκευής σας.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Η συνδρομή σας δεν ανανεώθηκε, αλλά εξακολουθείτε να έχετε πρόσβαση στα προνόμια του $productName έως τις $graceDate. Αναλάβετε δράση τώρα, αλλιώς θα χάσετε όλα τα προνόμια.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Η συνδρομή σας στο $productName δεν ανανεώθηκε. Διατηρείτε τα προνόμια του $productName έως τις $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Η συνδρομή σας στο $productName έχει λήξει. Ανανεώστε τώρα για να διατηρήσετε τα προνόμιά σας.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Η συνδρομή σας στο $productName έχει λήξει.';
  }

  @override
  String get nagbarManageSubscription => 'Διαχείριση συνδρομής';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Καλώς ήρθες στο $productFullName. Εξερεύνησε τα προνόμια του $productName και διαχειρίσου τη συνδρομή σου.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Προβολή λειτουργιών $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Ένας νέος κωδικός δώρου σε περιμένει στο απόθεμα δώρων σου.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Έχεις $count νέους κωδικούς δώρου που περιμένουν στο απόθεμα δώρων σου.';
  }

  @override
  String get nagbarViewGiftInventory => 'Προβολή αποθέματος δώρων';

  @override
  String get nagbarVisionaryMfa =>
      'Ενεργοποιήστε τον έλεγχο ταυτότητας δύο παραγόντων για να προστατεύσετε τον λογαριασμό σας Visionary.';

  @override
  String get nagbarEnableMfa => 'Ενεργοποίηση 2FA';

  @override
  String nagbarGuildMembershipCta(String communityName) {
    return 'Εγγραφείτε στην κοινότητα $communityName για να συνομιλήσετε με την ομάδα και να μείνετε ενημερωμένοι.';
  }

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderation actions in $communityName require two-factor authentication. Enable 2FA to kick, ban, time out, or delete messages here.';
  }

  @override
  String nagbarJoinCommunity(String communityName) {
    return 'Συμμετοχή στο $communityName';
  }

  @override
  String get nagbarPushNotification =>
      'Ενεργοποιήστε τις ειδοποιήσεις για να μην χάνετε μηνύματα και αναφορές.';

  @override
  String get nagbarEnableNotifications => 'Ενεργοποίηση ειδοποιήσεων';

  @override
  String get email => 'Email';

  @override
  String get emailInvalid => 'Παρακαλώ εισάγετε μια έγκυρη διεύθυνση email.';

  @override
  String get password => 'Κωδικός πρόσβασης';

  @override
  String get forgotPassword => 'Ξεχάσατε τον κωδικό σας;';

  @override
  String get logIn => 'Σύνδεση';

  @override
  String get logInWithPasskey => 'Σύνδεση με κλειδί πρόσβασης';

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
          'Συνδεόμενοι, αποδέχεστε τους <terms>Όρους παροχής υπηρεσιών</terms> και την <privacy>Πολιτική απορρήτου</privacy>.',
      'terms':
          'Συνδεόμενοι, αποδέχεστε τους <terms>Όρους παροχής υπηρεσιών</terms>.',
      'other':
          'Συνδεόμενοι, αποδέχεστε την <privacy>Πολιτική απορρήτου</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'Συνέχεια με $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Συνδεθείτε με τον πάροχο ενιαίας σύνδεσης του οργανισμού σας.';

  @override
  String get failedToStartSso => 'Αποτυχία έναρξης SSO';

  @override
  String get ssoCancelled => 'Η σύνδεση SSO ακυρώθηκε';

  @override
  String preferSso(String provider) {
    return 'Προτιμάτε να χρησιμοποιείτε SSO; Συνεχίστε με το $provider.';
  }

  @override
  String get needAccountPrompt => 'Χρειάζεστε λογαριασμό; ';

  @override
  String get register => 'Εγγραφή';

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
  String get orDivider => 'Ή';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get ipAuthCheckEmail => 'Έλεγξε το email σου';

  @override
  String ipAuthDescription(String email) {
    return 'Στείλαμε ένα email με έναν σύνδεσμο για την εξουσιοδότηση αυτής της σύνδεσης. Παρακαλώ ανοίξτε τα εισερχόμενά σας για το $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Η σύνδεση χάθηκε';

  @override
  String get ipAuthConnectionLostDescription =>
      'Χάσαμε τη σύνδεση ενώ περιμέναμε την εξουσιοδότηση. Παρακαλώ δοκιμάστε ξανά.';

  @override
  String get ipAuthLinkExpired => 'Ο σύνδεσμος σύνδεσης έληξε';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Αυτός ο σύνδεσμος εξουσιοδότησης έληξε. Παρακαλώ συνδεθείτε ξανά.';

  @override
  String get ipAuthResendEmail => 'Επανάληψη αποστολής email';

  @override
  String get ipAuthResent => 'Εστάλη ξανά';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$secondsδ';
  }

  @override
  String get back => 'Πίσω';

  @override
  String get next => 'Επόμενο';

  @override
  String get create => 'Δημιουργία';

  @override
  String get mfaTitle => 'Έλεγχος ταυτότητας δύο παραγόντων';

  @override
  String get mfaChooseMethod => 'Επιλέξτε μέθοδο επαλήθευσης';

  @override
  String get mfaMethodTotp => 'Εφαρμογή ελέγχου ταυτότητας';

  @override
  String get mfaMethodWebauthn => 'Κλειδί ασφαλείας / κλειδί πρόσβασης';

  @override
  String get mfaTotpDescription =>
      'Εισαγάγετε τον 6ψήφιο κωδικό από την εφαρμογή ελέγχου ταυτότητας ή έναν από τους εφεδρικούς κωδικούς σας.';

  @override
  String get mfaCodeLabel => 'Κωδικός';

  @override
  String get mfaTryAnotherMethod => 'Δοκιμάστε άλλη μέθοδο';

  @override
  String get mfaPasskeyUnavailable =>
      'Τα κλειδιά πρόσβασης από αυτήν την παρουσία δεν λειτουργούν σε αυτήν την εφαρμογή και ο λογαριασμός σας δεν έχει άλλη μέθοδο επαλήθευσης. Συνδεθείτε από το web.';

  @override
  String get mfaUseSecurityKey =>
      'Δοκιμάστε κλειδί ασφαλείας / κλειδί πρόσβασης';

  @override
  String get mfaUseBackupCode => 'Χρήση εφεδρικού κωδικού';

  @override
  String get mfaUseAuthenticatorCode =>
      'Χρήση κωδικού από την εφαρμογή ελέγχου ταυτότητας';

  @override
  String get accountSelectorTitle => 'Επιλέξτε λογαριασμό';

  @override
  String get accountSelectorDescription =>
      'Επιλέξτε έναν λογαριασμό για να συνεχίσετε ή προσθέστε έναν διαφορετικό.';

  @override
  String get accountAdd => 'Προσθήκη λογαριασμού';

  @override
  String get accountRemoveDescription =>
      'Αυτό θα καταργήσει την αποθηκευμένη συνεδρία για αυτόν τον λογαριασμό.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Αποσύνδεση από τον λογαριασμό $identifier;';
  }

  @override
  String get accountExpired => 'Έληξε';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Η συνεδρία σας για τον λογαριασμό $name έληξε. Συνδεθείτε ξανά.';
  }

  @override
  String get accountManageTitle => 'Διαχείριση λογαριασμών';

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
      'Δεν ήταν δυνατή η αλλαγή λογαριασμών. Δοκιμάστε ξανά.';

  @override
  String get profileTabMenuSwitchAccounts => 'Εναλλαγή λογαριασμών';

  @override
  String get statusChangeSheetTitle => 'Ορισμός κατάστασης';

  @override
  String get statusOnlineStatusSection => 'Κατάσταση σύνδεσης';

  @override
  String get statusOnline => 'Σε σύνδεση';

  @override
  String get statusIdle => 'Αδρανής';

  @override
  String get statusDnd => 'Μην ενοχλείτε';

  @override
  String get statusInvisible => 'Αόρατος';

  @override
  String get statusOffline => 'Εκτός σύνδεσης';

  @override
  String get statusUntilIChangeIt => 'Μέχρι να το αλλάξω';

  @override
  String get statusDontClear => 'Να μην γίνει εκκαθάριση';

  @override
  String get statusFor10Seconds => 'Για 10 δευτερόλεπτα';

  @override
  String get statusClearAfter10Seconds => '10 δευτερόλεπτα';

  @override
  String get statusClearAfter15Minutes => '15 λεπτά';

  @override
  String get statusClearAfter30Minutes => '30 λεπτά';

  @override
  String get statusClearAfter1Hour => '1 ώρα';

  @override
  String get statusClearAfter3Hours => '3 ώρες';

  @override
  String get statusClearAfter4Hours => '4 ώρες';

  @override
  String get statusClearAfter8Hours => '8 ώρες';

  @override
  String get statusClearAfter24Hours => '24 ώρες';

  @override
  String get statusClearAfter3Days => '3 ημέρες';

  @override
  String get statusDndDescription =>
      'Δεν θα λαμβάνετε ειδοποιήσεις στην επιφάνεια εργασίας';

  @override
  String get statusInvisibleDescription => 'Θα εμφανίζεστε εκτός σύνδεσης';

  @override
  String get customStatusSetTitle => 'Ορισμός προσαρμοσμένης κατάστασης';

  @override
  String get customStatusCurrentHint => 'Προσαρμοσμένη κατάσταση';

  @override
  String get customStatusClear => 'Εκκαθάριση προσαρμοσμένης κατάστασης';

  @override
  String get customStatusPlaceholder => 'Τι συμβαίνει;';

  @override
  String get customStatusChooseEmoji => 'Επιλέξτε ένα emoji';

  @override
  String get customStatusClearAfter => 'Εκκαθάριση μετά από';

  @override
  String get customStatusSave => 'Αποθήκευση';

  @override
  String get accountActive => 'Ενεργός λογαριασμός';

  @override
  String get signOut => 'Αποσύνδεση';

  @override
  String get suspendedTemporaryTitle => 'Ο λογαριασμός αναστάλθηκε';

  @override
  String get suspendedBannedTitle => 'Ο λογαριασμός ανεστάλη οριστικά';

  @override
  String get suspendedClosedTitle => 'Ο λογαριασμός έκλεισε';

  @override
  String get suspendedWhatHappened => 'Τι συνέβη';

  @override
  String get suspendedWhy => 'Γιατί';

  @override
  String get suspendedHowWeDecided => 'Πώς αποφασίσαμε';

  @override
  String get suspendedHowToAppeal => 'Πώς να κάνεις ένσταση';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Σημείωση από την ομάδα μας: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Αναγνωριστικό απόφασης: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Κανόνας: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Αν πιστεύετε ότι κάναμε λάθος, στείλτε email στο $email και συμπεριλάβετε το όνομα χρήστη σας.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Αν πιστεύετε ότι κάναμε λάθος, στείλτε email στο $email έως τις $deadline. Συμπεριλάβετε το αναγνωριστικό απόφασης και το όνομα χρήστη σας. Οι ενστάσεις είναι δωρεάν και κάθε μία εξετάζεται από έναν άνθρωπο.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Αν πιστεύετε ότι κάναμε λάθος, στείλτε email στο $email έως τις $deadline. Αν μπορείτε, γράψτε από τη διεύθυνση email του λογαριασμού σας και συμπεριλάβετε το αναγνωριστικό απόφασης. Οι ενστάσεις είναι δωρεάν και κάθε μία εξετάζεται από έναν άνθρωπο.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Για να μας ζητήσετε να διαγράψουμε τον λογαριασμό και τα δεδομένα σας, στείλτε email στο $email από τη διεύθυνση του λογαριασμού σας.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Για να μας ζητήσετε να διαγράψουμε τον λογαριασμό και τα δεδομένα σας, στείλτε email στο $email και συμπεριλάβετε το όνομα χρήστη σας.';
  }

  @override
  String get suspendedBackToLogin => 'Επιστροφή στη Σύνδεση';

  @override
  String get forgotPasswordTitle => 'Ξεχάσατε τον κωδικό σας;';

  @override
  String get forgotPasswordDescription =>
      'Εισάγετε το email σας και θα σας στείλουμε έναν σύνδεσμο για να επαναφέρετε τον κωδικό πρόσβασής σας.';

  @override
  String get forgotPasswordSubmit => 'Αποστολή συνδέσμου επαναφοράς';

  @override
  String get forgotPasswordSentTitle => 'Έλεγξε το email σου';

  @override
  String get forgotPasswordSentDescription =>
      'Στείλαμε οδηγίες επαναφοράς κωδικού στη διεύθυνση email σας. Ελέγξτε τα εισερχόμενά σας και ακολουθήστε τον σύνδεσμο για να επαναφέρετε τον κωδικό σας.';

  @override
  String get forgotPasswordBackToLogin => 'Επιστροφή στη σύνδεση';

  @override
  String get resetPasswordTitle => 'Ορισμός νέου κωδικού πρόσβασης';

  @override
  String get resetPasswordDescription =>
      'Εισαγάγετε τον νέο σας κωδικό παρακάτω για να ολοκληρώσετε τη διαδικασία επαναφοράς.';

  @override
  String get resetPasswordNewPassword => 'Νέος κωδικός πρόσβασης';

  @override
  String get resetPasswordConfirm => 'Επιβεβαίωση νέου κωδικού πρόσβασης';

  @override
  String get resetPasswordSubmit => 'Επαναφορά κωδικού πρόσβασης';

  @override
  String get resetPasswordMismatch => 'Οι κωδικοί πρόσβασης δεν ταιριάζουν.';

  @override
  String get recoverAccountTitle => 'Ανάκτηση του λογαριασμού σας';

  @override
  String get recoverAccountDescription =>
      'Εισαγάγετε το όνομα χρήστη σας και το κλειδί ανάκτησης από το κιτ ανάκτησής σας, και στη συνέχεια επιλέξτε έναν νέο κωδικό πρόσβασης.';

  @override
  String get recoverAccountNoKit =>
      'Δεν έχετε κιτ ανάκτησης; Ζητήστε από έναν διαχειριστή αυτής της παρουσίας έναν σύνδεσμο επαναφοράς κωδικού πρόσβασης.';

  @override
  String get recoveryKitTitle => 'Το κιτ ανάκτησής σου';

  @override
  String get recoveryKitCreatedDescription =>
      'Αν ξεχάσεις τον κωδικό σου, αυτό το κιτ είναι ο μόνος τρόπος να ξαναμπείς στον λογαριασμό σου. Φύλαξέ το κάπου ασφαλώς, όπως σε έναν διαχειριστή κωδικών πρόσβασης ή σε μια εκτυπωμένη κόπια.';

  @override
  String get recoveryKitReplacedDescription =>
      'Το παλιό σου κιτ ανάκτησης δεν λειτουργεί πλέον. Φύλαξε αυτό το νέο σε ασφαλές μέρος.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Ο κωδικός πρόσβασής σας έχει γίνει επαναφορά. Το παλιό σας κιτ ανάκτησης δεν λειτουργεί πλέον. Αποθηκεύστε αυτό το νέο κάπου ασφαλές.';

  @override
  String get recoveryKitWarning =>
      'Οποιοσδήποτε έχει αυτό το κλειδί μπορεί να επαναφέρει τον κωδικό πρόσβασής σας. Μην το μοιράζεστε ποτέ.';

  @override
  String get recoveryKitKeyLabel => 'Κλειδί ανάκτησης';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Κιτ ανάκτησης $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Κρατήστε αυτή τη σελίδα κάπου ασφαλή. Αν ξεχάσετε τον κωδικό πρόσβασής σας, μπορείτε να τη χρησιμοποιήσετε για να επανέλθετε στον λογαριασμό σας. Οποιοσδήποτε έχει αυτό το κλειδί ανάκτησης μπορεί να επαναφέρει τον κωδικό πρόσβασής σας, οπότε μην το μοιράζεστε ποτέ.';

  @override
  String get recoveryKitInstanceLabel => 'Διεύθυνση διακομιστή';

  @override
  String get recoveryKitCreatedAtLabel => 'Δημιουργήθηκε';

  @override
  String get recoveryKitQrCaption =>
      'Σάρωσε για να ανοίξεις τη σελίδα ανάκτησης με τα στοιχεία σου συμπληρωμένα.';

  @override
  String get recoveryKitStepsTitle => 'Πώς να ανακτήσετε τον λογαριασμό σας';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Μεταβείτε στο $recoverUrl ή σαρώστε τον κωδικό QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Εισαγάγετε το όνομα χρήστη σας και αυτό το κλειδί ανάκτησης.';

  @override
  String get recoveryKitStepPassword =>
      'Δημιουργήστε έναν νέο κωδικό πρόσβασης. Θα λάβετε ένα νέο κιτ ανάκτησης και αυτό θα πάψει να λειτουργεί.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Κωδικοί αντιγράφων ασφαλείας δύο παραγόντων';

  @override
  String get recoveryKitBackupCodesNote =>
      'Κάθε κωδικός λειτουργεί μία φορά στη θέση της εφαρμογής ελέγχου ταυτότητας.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Δεν ήταν δυνατή η φόρτωση των εφεδρικών κωδικών σας.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Συμπερίληψη των εφεδρικών κωδικών έλεγχου ταυτότητας δύο παραγόντων στην αποθηκευμένη εικόνα';

  @override
  String get recoveryKitCopy => 'Αντιγραφή';

  @override
  String get recoveryKitCopied => 'Το κλειδί ανάκτησης αντιγράφηκε';

  @override
  String get recoveryKitSaveImage => 'Αποθήκευση εικόνας';

  @override
  String get recoveryKitSaved => 'Το κιτ ανάκτησης αποθηκεύτηκε';

  @override
  String get recoveryKitSavedToPhotos =>
      'Το κιτ ανάκτησης αποθηκεύτηκε στις φωτογραφίες';

  @override
  String get recoveryKitSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση του κιτ ανάκτησης. Δοκίμασε ξανά ή αντέγραψε το κλειδί.';

  @override
  String get recoveryKitAcknowledge =>
      'Αποθήκευσα το κιτ ανάκτησής μου κάπου ασφαλώς';

  @override
  String get recoveryKitCreateFailed =>
      'Δεν ήταν δυνατή η δημιουργία του κιτ ανάκτησής σας. Μπορείτε να δημιουργήσετε ένα αργότερα στις ρυθμίσεις του λογαριασμού σας.';

  @override
  String get recoveryKitSectionTitle => 'Κιτ ανάκτησης';

  @override
  String get recoveryKitSectionDescription =>
      'Σας επιτρέπει να επαναφέρετε τον κωδικό πρόσβασής σας αν τον ξεχάσετε.';

  @override
  String get recoveryKitNone => 'Δεν έχετε ακόμη κιτ ανάκτησης';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Δημιουργήθηκε $time';
  }

  @override
  String get recoveryKitCreate => 'Δημιουργία κιτ ανάκτησης';

  @override
  String get recoveryKitCreateNew => 'Δημιουργία νέου κιτ';

  @override
  String get recoveryKitReplaceTitle => 'Δημιουργία νέου κιτ ανάκτησης;';

  @override
  String get recoveryKitReplaceDescription =>
      'Το τρέχον κιτ σας παύει να λειτουργεί μόλις δημιουργηθεί το νέο.';

  @override
  String get recoveryKitReminderTitle => 'Αποθήκευση κιτ ανάκτησης';

  @override
  String get recoveryKitReminderBody =>
      'Ο λογαριασμός σας δεν έχει διεύθυνση email. Αν ξεχάσετε τον κωδικό πρόσβασής σας, ένα κιτ ανάκτησης είναι ο μόνος τρόπος να ξαναμπείτε. Χρειάζεται μόνο ένα λεπτό.';

  @override
  String get registerUsernameSignInHint =>
      'Συνδέεστε με αυτό το όνομα χρήστη. Επιλέξτε ένα που θα θυμάστε.';

  @override
  String get registerUsernameTaken =>
      'Αυτό το όνομα χρήστη χρησιμοποιείται ήδη';

  @override
  String get registerUsernameAvailable =>
      'Αυτό το όνομα χρήστη είναι διαθέσιμο';

  @override
  String get claimAccountUsernameDescription =>
      'Διεκδίκησε τον λογαριασμό σου επιλέγοντας ένα όνομα χρήστη και έναν κωδικό πρόσβασης. Με αυτά θα συνδέεσαι, οπότε διάλεξε αυτά που θα θυμάσαι.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Ο λογαριασμός σας δεν έχει διεκδικηθεί ακόμη. Χωρίς όνομα χρήστη και κωδικό πρόσβασης, δεν θα μπορείτε να συνδεθείτε από άλλες συσκευές και μπορεί να χάσετε την πρόσβαση στον λογαριασμό σας. Διεκδικήστε τώρα τον λογαριασμό σας για να τον ασφαλίσετε.';

  @override
  String get registerTitle => 'Δημιουργία λογαριασμού';

  @override
  String get registerDisplayName => 'Όνομα εμφάνισης (προαιρετικό)';

  @override
  String get registerDisplayNameHint => 'Πώς να σε φωνάζουν;';

  @override
  String get registerUsername => 'Όνομα χρήστη (προαιρετικό)';

  @override
  String get registerUsernameHint => 'Αφήστε κενό για τυχαίο όνομα χρήστη';

  @override
  String get registerUsernameTagHint =>
      'Ένα tag 4 ψηφίων θα προστεθεί αυτόματα για να διασφαλιστεί η μοναδικότητα';

  @override
  String get registerDateOfBirth => 'Ημερομηνία γέννησης';

  @override
  String get registerDateOfBirthDone => 'Τέλος';

  @override
  String get registerDateOfBirthNotSet => 'Δεν έχει οριστεί';

  @override
  String get registerMonth => 'Μήνας';

  @override
  String get registerDay => 'Ημέρα';

  @override
  String get registerYear => 'Έτος';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Συμφωνώ με τους <terms>Όρους παροχής υπηρεσιών</terms> και την <privacy>Πολιτική απορρήτου</privacy>',
      'terms': 'Συμφωνώ με τους <terms>Όρους παροχής υπηρεσιών</terms>',
      'other': 'Συμφωνώ με την <privacy>Πολιτική απορρήτου</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Συμφωνώ ότι αυτή η παρουσία έχει μηδενική ανοχή σε απαράδεκτο περιεχόμενο ή καταχρηστικούς χρήστες και ότι οι διαχειριστές της μπορούν να αφαιρούν περιεχόμενο και λογαριασμούς που παραβιάζουν αυτούς τους κανόνες.';

  @override
  String get registerConfirmPassword => 'Επιβεβαίωση κωδικού πρόσβασης';

  @override
  String get registerSubmit => 'Δημιουργία λογαριασμού';

  @override
  String get registerHaveAccount => 'Έχεις ήδη λογαριασμό; ';

  @override
  String get registerPendingApproval =>
      'Το αίτημα λογαριασμού σας εκκρεμεί για έγκριση. Μπορείτε να συνδεθείτε αφού το εγκρίνει ένας διαχειριστής.';

  @override
  String get registerClosed =>
      'Οι εγγραφές είναι προς το παρόν κλειστές. Χρησιμοποιήστε έναν σύνδεσμο εγγραφής από διαχειριστή για να δημιουργήσετε λογαριασμό.';

  @override
  String get passkeyNoCredentials =>
      'Δεν βρέθηκαν κλειδιά πρόσβασης για αυτήν την εφαρμογή. Συνδεθείτε με email και κωδικό πρόσβασης αντ\' αυτού.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Αυτή η συσκευή δεν έχει κλειδί πρόσβασης για αυτόν τον λογαριασμό. Χρησιμοποιήστε τη συσκευή ή τη διαχείριση κωδικών πρόσβασης όπου το αποθηκεύσατε.';

  @override
  String get passkeyDeviceNotSupported =>
      'Τα κλειδιά πρόσβασης δεν υποστηρίζονται σε αυτήν τη συσκευή.';

  @override
  String get passkeyDomainNotAssociated =>
      'Τα κλειδιά πρόσβασης δεν έχουν διαμορφωθεί για αυτήν την εφαρμογή. Συνδεθείτε με email και κωδικό πρόσβασης αντ\' αυτού.';

  @override
  String get passkeyTimeout =>
      'Η πιστοποίηση κλειδιού πρόσβασης έληξε. Παρακαλώ προσπαθήστε ξανά.';

  @override
  String get passkeyFailed =>
      'Η πιστοποίηση με κλειδί πρόσβασης απέτυχε. Δοκιμάστε ξανά.';

  @override
  String get errorUnableToCreateAccount =>
      'Αδύνατη η δημιουργία λογαριασμού. Δοκιμάστε ξανά.';

  @override
  String get errorUnableToSignIn =>
      'Αδύνατη η σύνδεση αυτήν τη στιγμή. Δοκιμάστε ξανά.';

  @override
  String get errorServiceUnavailable =>
      'Αυτή η παρουσία είναι προσωρινά μη διαθέσιμη. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Μη έγκυρο email ή κωδικός πρόσβασης.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Μη έγκυρο όνομα χρήστη ή κωδικός πρόσβασης.';

  @override
  String get errorUnableToSendResetLink =>
      'Αδύνατη η αποστολή συνδέσμου επαναφοράς. Δοκιμάστε ξανά.';

  @override
  String get errorUnableToResetPassword =>
      'Αδύνατη η επαναφορά κωδικού πρόσβασης. Δοκιμάστε ξανά.';

  @override
  String get embedInviteJoin => 'Συμμετοχή στην κοινότητα';

  @override
  String get embedInviteGoTo => 'Μετάβαση στην κοινότητα';

  @override
  String embedInviteOnline(String count) {
    return '$count σε σύνδεση';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount Μέλη',
      one: '$formattedCount Μέλος',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Άγνωστη πρόσκληση';

  @override
  String get embedInviteUnknownSubtitle =>
      'Δοκιμάστε να ζητήσετε μια νέα πρόσκληση.';

  @override
  String get embedInviteHiddenTitle => 'Invite hidden';

  @override
  String get embedInviteHiddenSubtitle => 'Streamer mode hides invites.';

  @override
  String get inviteLinkHidden => 'Invite link hidden';

  @override
  String get embedInviteUnavailable => 'Η πρόσκληση δεν είναι διαθέσιμη';

  @override
  String get embedInviteJoinGroup => 'Συμμετοχή στην ομάδα';

  @override
  String get embedInviteAlreadyJoined => 'Έχετε ήδη γίνει μέλος';

  @override
  String get embedInviteDisabled => 'Οι προσκλήσεις απενεργοποιήθηκαν';

  @override
  String get embedInvitePaused =>
      'Οι προσκλήσεις έχουν τεθεί σε παύση για αυτήν την κοινότητα.';

  @override
  String embedInvitePausedRaid(String productName) {
    return 'Το $productName εντόπισε μια πιθανή επιδρομή, οπότε οι νέοι χρήστες δεν μπορούν να συμμετάσχουν αυτήν τη στιγμή.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Αυτή η κοινότητα έχει θέσει σε παύση τις προσκλήσεις. Μπορείτε να δοκιμάσετε ξανά αργότερα.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return 'Το $productName εντόπισε μια πιθανή επιδρομή σε αυτήν την κοινότητα. Οι προσκλήσεις έχουν τεθεί σε παύση, επομένως οι νέοι χρήστες δεν μπορούν να συμμετάσχουν αυτήν τη στιγμή.';
  }

  @override
  String get inviteAcceptTitle => 'Έχετε προσκληθεί να γίνετε μέλος';

  @override
  String get inviteAcceptJoinButton => 'Συμμετοχή στην κοινότητα';

  @override
  String get inviteAcceptGoToButton => 'Μετάβαση στην κοινότητα';

  @override
  String get inviteAcceptInvitesPaused => 'Προσκλήσεις σε παύση';

  @override
  String get inviteAcceptNotFoundTitle => 'Μη έγκυρη πρόσκληση';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Αυτή η πρόσκληση ενδέχεται να έχει λήξει ή να είναι μη έγκυρη.';

  @override
  String get invalidDeepLinkTitle => 'Ο σύνδεσμος δεν άνοιξε';

  @override
  String get invalidDeepLinkDescription =>
      'Αυτός ο σύνδεσμος ενδέχεται να είναι κατεστραμμένος, να είναι διαθέσιμος μόνο στο διαδίκτυο ή να μην έχετε πρόσβαση. Ελέγξτε τον σύνδεσμο και δοκιμάστε ξανά.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Μετάβαση στην αρχική';

  @override
  String get inviteAcceptJoinGroupButton => 'Συμμετοχή στην ομάδα';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Έχετε προσκληθεί να συμμετάσχετε σε μια ομαδική άμεση συνομιλία από τον/την $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'κάποιον';

  @override
  String get mentionUnknownChannel => 'άγνωστο-κανάλι';

  @override
  String get channelAccessDeniedTitle =>
      'Δεν επιτρέπεται η πρόσβαση στο κανάλι';

  @override
  String get channelAccessDeniedDescription =>
      'Δεν έχετε πρόσβαση στο κανάλι όπου στάλθηκε αυτό το μήνυμα.';

  @override
  String get messageJumpLinkNoAccess => 'Δεν υπάρχει πρόσβαση';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Κοινοποιημένο θέμα';

  @override
  String get embedThemeWebOnly =>
      'Μπορείς να εισαγάγεις θέματα μόνο στο web ή στον υπολογιστή.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Οραματιστής (ισόβια $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ημέρες $productName',
      one: '$count ημέρα $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count εβδομάδες $productName',
      one: '$count εβδομάδα $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count μήνες $productName',
      one: '$count μήνας $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count έτη $productName',
      one: '$count έτος $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Από $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Πατήστε για να παραλάβετε το δώρο σας!';

  @override
  String get embedGiftAlreadyRedeemed => 'Έχει ήδη εξαργυρωθεί';

  @override
  String get embedGiftClaimAccountHelp =>
      'Διεκδικήστε τον λογαριασμό σας για να εξαργυρώσετε αυτό το δώρο.';

  @override
  String get embedGiftClaim => 'Παραλαβή δώρου';

  @override
  String get embedGiftClaimAccount => 'Διεκδίκηση λογαριασμού για εξαργύρωση';

  @override
  String get embedGiftUnknownTitle => 'Άγνωστο δώρο';

  @override
  String get embedGiftUnknownSubtitle =>
      'Αυτός ο κωδικός δώρου δεν είναι έγκυρος ή έχει ήδη παραληφθεί.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Διεκδίκησε το δώρο σου για να ενεργοποιήσεις τη συνδρομή σου στο $productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Αυτό το δώρο έχει ήδη παραληφθεί.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Αυτό το δώρο δεν μπορεί να εξαργυρωθεί στην εφαρμογή iOS. Μπορείτε να το εξαργυρώσετε στην εφαρμογή για υπολογιστές.';

  @override
  String get giftAcceptMaybeLater => 'Ίσως αργότερα';

  @override
  String get giftRedeemedToast => 'Το δώρο εξαργυρώθηκε!';

  @override
  String get giftRedeemInvalidTitle => 'Μη έγκυρος κωδικός δώρου';

  @override
  String get giftRedeemInvalidMessage =>
      'Αυτός ο κωδικός είναι μη έγκυρος ή έχει ήδη χρησιμοποιηθεί.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Το δώρο έχει ήδη εξαργυρωθεί';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Αυτός ο κωδικός έχει ήδη εξαργυρωθεί.';

  @override
  String get giftRedeemNotFoundTitle => 'Το δώρο δεν βρέθηκε';

  @override
  String get giftRedeemNotFoundMessage => 'Αυτός ο κωδικός δεν υπάρχει.';

  @override
  String get giftRedeemFailedTitle => 'Αποτυχία εξαργύρωσης δώρου';

  @override
  String get giftRedeemFailedMessage =>
      'Δεν ήταν δυνατή η εξαργύρωση αυτού του δώρου. Δοκιμάστε ξανά.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Δεν μπορείτε να εξαργυρώσετε αυτό το δώρο';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Οι λογαριασμοί Visionary δεν μπορούν να εξαργυρώσουν δώρα Plutonium. Αντιγράψτε τον σύνδεσμο για να τον μοιραστείτε με έναν φίλο.';

  @override
  String get giftCopyLink => 'Αντιγραφή συνδέσμου δώρου';

  @override
  String get privacySettings => 'Ρυθμίσεις απορρήτου';

  @override
  String get privacyDirectMessages => 'Απευθείας μηνύματα';

  @override
  String get privacyDirectMessagesDescription =>
      'Να επιτρέπονται άμεσες συνομιλίες από άλλα μέλη σε αυτήν την κοινότητα';

  @override
  String get privacyBotDirectMessages => 'Απευθείας μηνύματα bot';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Να επιτρέπονται στα bots από αυτήν την κοινότητα να σας στέλνουν άμεσες συνομιλίες';

  @override
  String get privacyMutualDmsDisabled =>
      'Οι διαχειριστές της κοινότητας έχουν απενεργοποιήσει τη λήψη άμεσων συνομιλιών αποκλειστικά από αμοιβαία μέλη σε αυτήν την κοινότητα.';

  @override
  String get communityDebug => 'Εντοπισμός σφαλμάτων κοινότητας';

  @override
  String get copiedToClipboard => 'Αντιγράφηκε στο πρόχειρο';

  @override
  String get notificationSettings => 'Ρυθμίσεις ειδοποιήσεων';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Σίγαση $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Η σίγαση μιας κοινότητας αποτρέπει την εμφάνιση ενδείξεων μη αναγνωσμένων και ειδοποιήσεων, εκτός αν σας γίνει αναφορά.';

  @override
  String get notificationCommunitySettings =>
      'Ρυθμίσεις ειδοποιήσεων κοινότητας';

  @override
  String get notificationAllMessages => 'Όλα τα μηνύματα';

  @override
  String get notificationOnlyMentions => 'Μόνο αναφορές';

  @override
  String get notificationNothing => 'Τίποτα';

  @override
  String get notificationSuppressEveryone => 'Καταστολή @everyone και @here';

  @override
  String get notificationSuppressRoles => 'Καταστολή όλων των @αναφορών ρόλων';

  @override
  String get notificationMobilePush => 'Ειδοποιήσεις push σε κινητό';

  @override
  String get notificationOverrides => 'Παρακάμψεις ειδοποιήσεων';

  @override
  String get notificationSelectChannel => 'Επιλέξτε ένα κανάλι ή κατηγορία';

  @override
  String get notificationOnlyAtMentions => 'Μόνο @αναφορές';

  @override
  String get notificationMuteChannel => 'Σίγαση καναλιού';

  @override
  String get notificationUnmuteChannel => 'Κατάργηση σίγασης καναλιού';

  @override
  String get notificationUseCategoryDefault => 'Χρήση προεπιλογής κατηγορίας';

  @override
  String get notificationUseCommunityDefault => 'Χρήση προεπιλογής κοινότητας';

  @override
  String get notificationNoCategory => 'Χωρίς κατηγορία';

  @override
  String get dmMarkAsRead => 'Σήμανση ως αναγνωσμένου';

  @override
  String get dmMuteConversation => 'Σίγαση DM';

  @override
  String get dmUnmuteConversation => 'Κατάργηση σίγασης DM';

  @override
  String get dmPinDm => 'Καρφίτσωμα DM';

  @override
  String get dmUnpinDm => 'Κατάργηση καρφιτσώματος DM';

  @override
  String get dmAlwaysShowInSidebar => 'Εμφάνιση πάντα στην πλαϊνή μπάρα';

  @override
  String get dmRemoveFromAlwaysShown => 'Αφαίρεση από πάντα εμφανιζόμενα';

  @override
  String get dmCloseDm => 'Κλείσιμο DM';

  @override
  String get dmCloseDmConfirmTitle => 'Κλείσιμο DM';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Είστε σίγουροι ότι θέλετε να κλείσετε το απευθείας μήνυμά σας με τον/την $username; Μπορείτε πάντα να το ανοίξετε ξανά αργότερα.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Να διαγραφούν τα μηνύματά σας σε αυτήν τη συνομιλία;';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Αυτό θα διαγράψει οριστικά κάθε μήνυμα που έχετε στείλει ποτέ σε αυτήν τη συνομιλία. Αυτή η ενέργεια δεν μπορεί να αναιρεθεί.';

  @override
  String get dmCopyChannelId => 'Αντιγραφή αναγνωριστικού καναλιού';

  @override
  String get dmChannelIdCopied => 'Αντιγράφηκε το αναγνωριστικό καναλιού';

  @override
  String get dmCopyUserId => 'Αντιγραφή αναγνωριστικού χρήστη';

  @override
  String get dmUserIdCopied => 'Αντιγράφηκε το αναγνωριστικό χρήστη';

  @override
  String get dmViewProfile => 'Προβολή προφίλ';

  @override
  String get dmVoiceCall => 'Έναρξη φωνητικής κλήσης';

  @override
  String get incomingVoiceCallTitle => 'Εισερχόμενη φωνητική κλήση';

  @override
  String get incomingVoiceCallSubtitle => 'Voice call';

  @override
  String get incomingVoiceCallAccept => 'Απάντηση';

  @override
  String get incomingVoiceCallDecline => 'Απόρριψη';

  @override
  String get incomingVoiceCallLabel => 'Εισερχόμενη κλήση';

  @override
  String get incomingVoiceCallNotificationChannel => 'Incoming calls';

  @override
  String get missedVoiceCallNotificationChannel => 'Missed calls';

  @override
  String get incomingVoiceCallIgnore => 'Αγνόηση';

  @override
  String get directVoiceCallNotEligible =>
      'Αυτή η κλήση δεν μπορεί να ξεκινήσει αυτήν τη στιγμή. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get voiceJoinCallFailed =>
      'Δεν ήταν δυνατή η σύνδεση σε αυτήν την κλήση. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Δεν ήταν δυνατή η συμμετοχή σε αυτήν την κλήση. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Δεν ήταν δυνατή η ενημέρωση αυτής της κλήσης στον διακομιστή. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

  @override
  String get dmAddNote => 'Προσθήκη σημείωσης';

  @override
  String get dmEditGroup => 'Επεξεργασία ομάδας';

  @override
  String get dmInviteToCommunity => 'Πρόσκληση στην κοινότητα';

  @override
  String get dmBlock => 'Μπλοκάρισμα';

  @override
  String get dmLeaveGroup => 'Αποχώρηση από την ομάδα';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Στάλθηκε πρόσκληση συμμετοχής στην κοινότητα $communityName';
  }

  @override
  String get dmInviteSendFailed =>
      'Δεν ήταν δυνατή η αποστολή της πρόσκλησης. Δοκιμάστε ξανά.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Μέλη',
      one: '$count Μέλος',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Για 15 λεπτά';

  @override
  String get dmMuteFor30Min => 'Για 30 λεπτά';

  @override
  String get dmMuteFor1Hour => 'Για 1 ώρα';

  @override
  String get dmMuteFor3Hours => 'Για 3 ώρες';

  @override
  String get dmMuteFor4Hours => 'Για 4 ώρες';

  @override
  String get dmMuteFor8Hours => 'Για 8 ώρες';

  @override
  String get dmMuteFor24Hours => 'Για 24 ώρες';

  @override
  String get dmMuteFor3Days => 'Για 3 ημέρες';

  @override
  String get dmMuteForever => 'Μέχρι να το ενεργοποιήσω ξανά';

  @override
  String get dmPinGroupDm => 'Καρφίτσωμα ομαδικής συνομιλίας';

  @override
  String get dmUnpinGroupDm => 'Κατάργηση καρφιτσώματος ομαδικής συνομιλίας';

  @override
  String get dmUnnamedGroup => 'Ομάδα χωρίς όνομα';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Ομάδα του/της $resolvedName';
  }

  @override
  String get dmFavoriteDm => 'Προσθήκη DM στα αγαπημένα';

  @override
  String get dmUnfavoriteDm => 'Αφαίρεση DM από τα αγαπημένα';

  @override
  String get dmFavoriteGroupDm => 'Προσθήκη ομαδικής συνομιλίας στα αγαπημένα';

  @override
  String get dmUnfavoriteGroupDm =>
      'Αφαίρεση ομαδικής συνομιλίας από τα αγαπημένα';

  @override
  String get dmChangeFriendNickname => 'Αλλαγή ψευδώνυμου φίλου';

  @override
  String get dmRemoveFriend => 'Κατάργηση φίλου';

  @override
  String get dmAddFriend => 'Προσθήκη φίλου';

  @override
  String get dmAcceptFriendRequest => 'Αποδοχή αιτήματος φιλίας';

  @override
  String get dmIgnoreFriendRequest => 'Αγνόηση αιτήματος φιλίας';

  @override
  String get dmFriendRequestSent => 'Το αίτημα φιλίας στάλθηκε';

  @override
  String get dmUnblock => 'Ξεμπλοκάρισμα';

  @override
  String get dmDebugUser => 'Εντοπισμός σφαλμάτων χρήστη';

  @override
  String get dmDebugChannel => 'Εντοπισμός σφαλμάτων καναλιού';

  @override
  String get dmDebugCategory => 'Εντοπισμός σφαλμάτων κατηγορίας';

  @override
  String get dmPinned => 'Καρφιτσωμένο DM';

  @override
  String get dmUnpinned => 'Καταργήθηκε το καρφίτσωμα του DM';

  @override
  String get dmMuted => 'Σίγαση Συνομιλίας';

  @override
  String get dmUnmuted => 'Επαναφορά Ήχου Συνομιλίας';

  @override
  String get dmRemoveFriendConfirmTitle => 'Κατάργηση φίλου';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Είστε σίγουροι ότι θέλετε να αφαιρέσετε τον/την $username ως φίλο/η;';
  }

  @override
  String get dmBlockConfirmTitle => 'Μπλοκάρισμα χρήστη';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Είστε σίγουροι ότι θέλετε να μπλοκάρετε τον/την $username; Δεν θα μπορεί να σας στείλει μηνύματα ή αιτήματα φιλίας.';
  }

  @override
  String get dmFriendRequestSentToast => 'Το αίτημα φιλίας στάλθηκε';

  @override
  String get dmAddFriends => 'Προσθήκη φίλων';

  @override
  String get addFriendSheetTitle => 'Προσθήκη φίλου';

  @override
  String get addFriendUsernameLabel => 'Όνομα χρήστη φίλου';

  @override
  String get addFriendSendRequest => 'Αποστολή αιτήματος';

  @override
  String get addFriendNoUserFound =>
      'Δεν βρέθηκε χρήστης με αυτό το όνομα χρήστη.';

  @override
  String get addFriendInvalidUsername =>
      'Εισαγάγετε έγκυρο όνομα χρήστη (Όνομα χρήστη#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Το αίτημα φιλίας στάλθηκε';

  @override
  String get addFriendClaimTitle => 'Διεκδικήστε τον λογαριασμό σας';

  @override
  String get addFriendClaimDescription =>
      'Διεκδικήστε τον λογαριασμό σας για να στείλετε αιτήματα φιλίας.';

  @override
  String get addFriendVerifyTitle => 'Επαληθεύστε το email σας';

  @override
  String get addFriendVerifyDescription =>
      'Πρέπει να επαληθεύσετε τη διεύθυνση email σας πριν στείλετε αιτήματα φιλίας.';

  @override
  String get addFriendVerifyEmail => 'Επαλήθευση email';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Εισερχόμενα αιτήματα φιλίας ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Εξερχόμενα αιτήματα φιλίας ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Εισερχόμενο αίτημα φιλίας';

  @override
  String get addFriendOutgoingStatus => 'Το αίτημα φιλίας στάλθηκε';

  @override
  String get addFriendViewProfile => 'Προβολή προφίλ';

  @override
  String get addFriendAccept => 'Αποδοχή';

  @override
  String get addFriendIgnore => 'Αγνόηση';

  @override
  String get addFriendAcceptTitle => 'Αποδοχή αιτήματος φιλίας';

  @override
  String get addFriendIgnoreTitle => 'Αγνόηση αιτήματος φιλίας';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Να αποδεχτείτε το αίτημα φιλίας από τον/την $userName;';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Να αγνοήσετε το αίτημα φιλίας από τον/την $displayName;';
  }

  @override
  String get addFriendCancelRequest => 'Ακύρωση αιτήματος';

  @override
  String get addFriendCancelRequestFailed =>
      'Δεν ήταν δυνατή η ακύρωση του αιτήματος φιλίας. Δοκιμάστε ξανά.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Δεν δέχονται αιτήματα φιλίας αυτήν τη στιγμή.';

  @override
  String get addFriendUnblockFirst =>
      'Ξεμπλοκάρετέ τους πρώτα για να στείλετε αίτημα φιλίας.';

  @override
  String get addFriendCannotSendToSelf =>
      'Δεν μπορείτε να στείλετε αίτημα φιλίας στον εαυτό σας.';

  @override
  String get addFriendAlreadyFriends => 'Είστε ήδη φίλοι με αυτόν τον χρήστη.';

  @override
  String get addFriendClaimToSend =>
      'Ολοκληρώστε την εγγραφή για να στείλετε αιτήματα φιλίας.';

  @override
  String get addFriendVerifyToSend =>
      'Επαληθεύστε το email σας πριν στείλετε αιτήματα φιλίας.';

  @override
  String get addFriendFriendsListFull =>
      'Η λίστα φίλων σας ή η δική τους είναι πλήρης. Αφαιρέστε κάποιον και δοκιμάστε ξανά.';

  @override
  String get addFriendSendFailedTitle =>
      'Δεν ήταν δυνατή η αποστολή αιτήματος φιλίας';

  @override
  String get addFriendSendFailedMessage =>
      'Δεν ήταν δυνατή η αποστολή του αιτήματος φιλίας. Δοκιμάστε ξανά.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Σύστημα';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Βρες το emoji των ονείρων σου';

  @override
  String get emojiSearchEmpty =>
      'Κανένα emoji δεν ταιριάζει με την αναζήτησή σου';

  @override
  String get emojiAutocompleteDefaultLabel => 'Προεπιλεγμένο emoji';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Αυτό είναι ένα προεπιλεγμένο emoji στο $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Αυτό το emoji προέρχεται από αυτήν την κοινότητα. Μπορείς να το χρησιμοποιήσεις παντού.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Αυτό είναι ένα προσαρμοσμένο emoji από μια κοινότητα.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Αυτό είναι ένα προσαρμοσμένο emoji από μια κοινότητα. Ζήτησε από τον δημιουργό μια πρόσκληση για να χρησιμοποιήσεις αυτό το emoji.';

  @override
  String get emojiInfoFromHeader => 'Αυτό το emoji προέρχεται από';

  @override
  String get emojiInfoDiscoverableCommunity => 'Καταχωρισμένη στην Εξερεύνηση';

  @override
  String get emojiInfoPrivateCommunity => 'Ιδιωτική κοινότητα';

  @override
  String get emojiInfoVerifiedCommunity => 'Επαληθευμένη κοινότητα';

  @override
  String get emojiInfoAddToFavorites => 'Προσθήκη στα αγαπημένα';

  @override
  String get emojiInfoRemoveFromFavorites => 'Αφαίρεση από τα αγαπημένα';

  @override
  String get emojiFrequentlyUsed => 'Συχνά χρησιμοποιούμενα';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabMedia => 'Πολυμέσα';

  @override
  String get emojiTabStickers => 'Αυτοκόλλητα';

  @override
  String get emojiTabEmojis => 'Emoji';

  @override
  String get gifPickerSearch => 'Αναζήτηση GIF';

  @override
  String get gifPickerSearchKlipy => 'Αναζήτηση Klipy';

  @override
  String get gifPickerSearchTenor => 'Αναζήτηση Tenor';

  @override
  String get gifPickerFavorites => 'Αγαπημένα';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Δεν υπάρχουν ακόμα αγαπημένα GIF';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Κάνε αστέρι ένα GIF για να το δεις εδώ.';

  @override
  String get gifPickerTrending => 'Δημοφιλή GIF';

  @override
  String get gifPickerNoResultsTitle => 'Κανένα αποτέλεσμα αναζήτησης';

  @override
  String get gifPickerNoResultsDescription => 'Δοκιμάστε άλλον όρο αναζήτησης';

  @override
  String get gifPickerLoadFailedTitle => 'Αδυναμία φόρτωσης GIF';

  @override
  String get gifPickerLoadFailedBody =>
      'Έλεγξε τη σύνδεσή σου και δοκίμασε ξανά.';

  @override
  String get emojiCategoryPeople => 'Άτομα';

  @override
  String get emojiCategoryNature => 'Φύση';

  @override
  String get emojiCategoryFood => 'Φαγητό & ποτό';

  @override
  String get emojiCategoryActivity => 'Δραστηριότητες';

  @override
  String get emojiCategoryTravel => 'Ταξίδια και μέρη';

  @override
  String get emojiCategoryObjects => 'Αντικείμενα';

  @override
  String get emojiCategorySymbols => 'Σύμβολα';

  @override
  String get emojiCategoryFlags => 'Σημαίες';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Ξεκλειδώστε $emojiCount από $communityCount με το Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Να μην εμφανιστεί ξανά';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count προσαρμοσμένα emoji',
      one: '$count προσαρμοσμένο emoji',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κοινότητες',
      one: '$count κοινότητα',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Βρες το τέλειο αυτοκόλλητο';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle =>
      'Δεν υπάρχουν διαθέσιμα αυτοκόλλητα';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Γίνετε μέλος μιας κοινότητας με αυτοκόλλητα για να τα χρησιμοποιείτε εδώ.';

  @override
  String get stickerPickerEmptyHereTitle =>
      'Δεν υπάρχουν διαθέσιμα αυτοκόλλητα';

  @override
  String get stickerPickerEmptyHereBody =>
      'Δεν υπάρχουν διαθέσιμα αυτοκόλλητα σε αυτήν τη συνομιλία.';

  @override
  String get stickerPickerNoResultsTitle => 'Δεν βρέθηκαν αυτοκόλλητα';

  @override
  String get stickerPickerNoResultsBody =>
      'Δοκιμάστε έναν διαφορετικό όρο αναζήτησης.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Ξεκλειδώστε $stickerCount από $communityCount με το Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αυτοκόλλητα',
      one: '$count αυτοκόλλητο',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Προειδοποίηση για εξωτερικό σύνδεσμο';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Πρόκειται να αποχωρήσετε από το $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Οι εξωτερικοί σύνδεσμοι μπορεί να είναι επικίνδυνοι. Παρακαλώ προσέξτε.';

  @override
  String get externalLinkWarningDestinationUrl => 'URL προορισμού:';

  @override
  String get externalLinksSectionTitle => 'Εξωτερικοί σύνδεσμοι';

  @override
  String get externalLinksSectionDescription =>
      'Ρυθμίστε πώς θα γίνεται ο χειρισμός των προειδοποιήσεων εξωτερικών συνδέσμων.';

  @override
  String get externalLinkWarningTrustPrefix => 'Πάντα να εμπιστεύεσαι ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — παράλειψη αυτής της προειδοποίησης την επόμενη φορά';

  @override
  String get externalLinkVisitSite => 'Επίσκεψη στον ιστότοπο';

  @override
  String get externalLinkTrustAllLabel =>
      'Εμπιστοσύνη σε όλους τους εξωτερικούς συνδέσμους';

  @override
  String get externalLinkStripTrackingLabel =>
      'Αφαίρεση παραμέτρων παρακολούθησης από URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'Αυτόματη αφαίρεση παραμέτρων παρακολούθησης (όπως utm_source, fbclid, gclid) από τις διευθύνσεις URL στα μηνύματα που στέλνετε. Καθαρίζει τον σύνδεσμο πριν φτάσει σε οποιονδήποτε άλλο.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Να εμπιστεύεστε όλους τους εξωτερικούς συνδέσμους;';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Έτσι θα εμπιστεύεστε όλους τους εξωτερικούς συνδέσμους και θα παραλείπετε την προειδοποίηση για κάθε τομέα. Οι υπάρχοντες αξιόπιστοι τομείς σας θα αντικατασταθούν. Αυτό είναι λιγότερο ασφαλές.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Εμπιστοσύνη σε όλους';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Να μην εμπιστεύεστε πλέον όλους τους συνδέσμους;';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Οι προειδοποιήσεις για εξωτερικούς συνδέσμους θα εμφανιστούν ξανά. Θα χρειαστεί να προσθέσετε μεμονωμένα τους αξιόπιστους τομείς.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Απενεργοποίηση εμπιστοσύνης όλων των συνδέσμων';

  @override
  String get externalLinkTrustedAllDescription =>
      'Όλοι οι εξωτερικοί σύνδεσμοι θεωρούνται αξιόπιστοι. Δεν θα εμφανίζονται προειδοποιήσεις.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Έχεις $count έμπιστο(ους) τομέα(εις). Πρόσθεσε περισσότερους επιλέγοντας το πλαίσιο κατά την επίσκεψη σε εξωτερικούς συνδέσμους.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Όταν είναι ενεργοποιημένο, δεν θα εμφανίζονται προειδοποιήσεις για εξωτερικούς συνδέσμους. Αυτό είναι λιγότερο ασφαλές.';

  @override
  String get imageFileTooLarge =>
      'Το αρχείο εικόνας είναι πολύ μεγάλο. Επιλέξτε ένα αρχείο μικρότερο από 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Τα κινούμενα avatar απαιτούν Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Οι κινούμενες κορδέλες απαιτούν Plutonium';

  @override
  String get animatedAvifNotSupported => 'Δεν υποστηρίζονται κινούμενα AVIF';

  @override
  String get animatedAvifNotSupportedBody =>
      'Η περικοπή και η περιστροφή κινούμενων αρχείων AVIF δεν υποστηρίζονται ακόμη. Αν προχωρήσεις, θα μεταφορτωθεί στην αρχική του μορφή.';

  @override
  String get uploadAsIs => 'Μεταφόρτωση ως έχει';

  @override
  String get croppingAnimatedNotSupported =>
      'Η περικοπή κινούμενων εικόνων δεν υποστηρίζεται ακόμη. Θα χρησιμοποιηθεί η αρχική μεταφόρτωση.';

  @override
  String get cropAvatar => 'Περικοπή avatar';

  @override
  String get cropBanner => 'Περικοπή banner';

  @override
  String get skip => 'Παράλειψη';

  @override
  String get crop => 'Περικοπή';

  @override
  String get cropTouchHint => 'Τσιμπήστε για ζουμ, σύρετε για αλλαγή θέσης';

  @override
  String get cropMouseHint =>
      'Σύρετε τις γωνίες για αλλαγή μεγέθους, σύρετε στο εσωτερικό για μετακίνηση';

  @override
  String get changeYourFluxerTag => 'Αλλαγή ονόματος χρήστη';

  @override
  String get fluxerTagDescriptionBase =>
      'Τα ονόματα χρήστη μπορούν να περιέχουν μόνο γράμματα (a-z, A-Z), αριθμούς (0-9) και κάτω παύλες. Δεν γίνεται διάκριση πεζών-κεφαλαίων στα ονόματα χρήστη.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Τα ονόματα χρήστη μπορούν να περιέχουν μόνο γράμματα (a-z, A-Z), αριθμούς (0-9) και κάτω παύλες. Τα ονόματα χρήστη δεν λαμβάνουν υπόψη πεζά/κεφαλαία. Μπορείς να επιλέξεις οποιοδήποτε διαθέσιμο 4ψήφιο tag από #0000 έως #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Τα ονόματα χρήστη μπορούν να περιέχουν μόνο γράμματα (a-z, A-Z), αριθμούς (0-9) και κάτω παύλες. Τα ονόματα χρήστη δεν λαμβάνουν υπόψη πεζά/κεφαλαία. Μπορείς να επιλέξεις οποιοδήποτε διαθέσιμο 4ψήφιο tag από #0001 έως #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Μεταξύ $min και $max χαρακτήρων';
  }

  @override
  String get validationAllowedChars =>
      'Μόνο γράμματα (a-z, A-Z), αριθμοί (0-9) και κάτω παύλες (_)';

  @override
  String get fluxerTagAlreadyTaken =>
      'Αυτό το όνομα χρήστη χρησιμοποιείται ήδη';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Το Όνομα χρήστη $username#$discriminator έχει ήδη ληφθεί. Η συνέχιση θα επαναφέρει αυτόματα τον διακριτικό σου αριθμό.';
  }

  @override
  String get customTagIsTemporary => 'Το προσαρμοσμένο tag είναι προσωρινό';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Το προσαρμοσμένο 4ψήφιο tag σου είναι διαθέσιμο μόνο όσο η συνδρομή σου Plutonium είναι ενεργή. Όταν η συνδρομή σου λήξει στις $date, το tag σου θα επανέλθει σε έναν τυχαία εκχωρημένο αριθμό μετά από μια περίοδο χάριτος 3 ημερών.';
  }

  @override
  String get customTagTemporaryBody =>
      'Το προσαρμοσμένο 4ψήφιο tag σου είναι διαθέσιμο μόνο όσο η συνδρομή σου Plutonium είναι ενεργή. Όταν η συνδρομή σου λήξει, το tag σου θα επανέλθει σε έναν τυχαία εκχωρημένο αριθμό μετά από μια περίοδο χάριτος 3 ημερών.';

  @override
  String get iUnderstandContinue => 'Το καταλαβαίνω, Συνέχεια';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Αν αποθηκεύσεις αυτό το Όνομα χρήστη, το προσαρμοσμένο 4ψήφιο tag σου θα επανέλθει σε έναν τυχαίο αριθμό όταν λήξει η συνδρομή σου Plutonium. Αν η συνδρομή σου δεν ανανεωθεί, θα έχεις μια περίοδο χάριτος 3 ημερών πριν αλλάξει το tag.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Το προσαρμοσμένο 4ψήφιο tag σου (#$discriminator) είναι ενεργό όσο η συνδρομή σου Plutonium είναι ενεργή. Αν η συνδρομή σου λήξει ή δεν ανανεωθεί μετά από μια περίοδο χάριτος 3 ημερών, το tag σου θα επανέλθει σε έναν τυχαίο αριθμό.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Προσάρμοσε το 4ψήφιο tag σου ή κράτησέ το όταν αλλάζεις το όνομα χρήστη σου';

  @override
  String get fluxerTagUpdated => 'Το όνομα χρήστη ενημερώθηκε';

  @override
  String get fluxerTagUpdateFailed =>
      'Αποτυχία ενημέρωσης του Όνομα χρήστη. Προσπάθησε ξανά.';

  @override
  String get continueAction => 'Συνέχεια';

  @override
  String get profileCustomizationTitle => 'Προσαρμογή προφίλ';

  @override
  String get profileCustomizationDescription =>
      'Επεξεργαστείτε την εμφάνιση του προφίλ σας και δείτε μια ζωντανή προεπισκόπηση';

  @override
  String get usernameLabel => 'Όνομα χρήστη';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Διεκδικήστε τον λογαριασμό σας για να αλλάξετε το όνομα χρήστη σας';

  @override
  String get changeFluxerTag => 'Αλλαγή ονόματος χρήστη';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Προσαρμόστε την 4ψήφια ετικέτα σας (#$discriminator) όπως θέλετε με το Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Αλλαγή του ονόματος χρήστη και της 4ψήφιας ετικέτας σας';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Η προσαρμοσμένη ετικέτα σας (#$discriminator) συνδέεται με τη συνδρομή σας Plutonium και θα επανέλθει σε τυχαία ετικέτα αν λήξει.';
  }

  @override
  String get displayNameLabel => 'Όνομα εμφάνισης';

  @override
  String get pronounsLabel => 'Αντωνυμίες';

  @override
  String get avatarLabel => 'Εικόνα προφίλ';

  @override
  String get changeAvatar => 'Αλλαγή avatar';

  @override
  String get removeAvatar => 'Κατάργηση avatar';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Μέγιστο 10MB. Συνιστάται: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Αλλαγή banner';

  @override
  String get removeBanner => 'Κατάργηση banner';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Μέγιστο 10MB. Ελάχιστο: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Χρώμα έμφασης';

  @override
  String get accentColorDescription =>
      'Προσαρμόζει το χρώμα του περιγράμματος και του banner στο προφίλ σας';

  @override
  String get aboutMeLabel => 'Σχετικά με εμένα';

  @override
  String get aboutMeHelperText =>
      'Μπορείτε να χρησιμοποιήσετε συνδέσμους, emoji και μορφοποίηση κειμένου (markdown).';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Σήματα';

  @override
  String get profileBadgesSettingsDescription =>
      'Επιλέξτε ποια σήματα βλέπουν οι άλλοι στο προφίλ σας.';

  @override
  String get profileBadgesSettingsEmpty => 'Δεν έχετε ακόμα κανένα σήμα.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση των σημάτων σας.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Εμφάνιση του $badgeLabel στο προφίλ σας';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Εμφάνιση όλων των σημάτων';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count ακόμη σήματα, εμφάνιση όλων',
      one: '+$count ακόμη σήμα, εμφάνιση όλων',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Εμφανίζεται μόνο όταν το σήμα Visionary σας είναι ορατό και δεν εμφανίζεται ως συνδρομή.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Απόρρητο Σήματος Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Ελέγξτε πώς εμφανίζεται το σήμα Plutonium σας σε άλλους';

  @override
  String get hidePlutoniumBadgeLabel => 'Απόκρυψη σήματος Plutonium εντελώς';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Αποκρύψτε πλήρως το σήμα Plutonium σας από άλλους χρήστες';

  @override
  String get hidePlutoniumPurchaseDate =>
      'Απόκρυψη ημερομηνίας αγοράς Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Απόκρυψη ημερομηνίας αγοράς Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Αφαιρέστε την ημερομηνία πρώτης αγοράς Plutonium από το σήμα σας';

  @override
  String get maskVisionaryAsSubscription =>
      'Εμφάνιση του Visionary ως συνδρομής';

  @override
  String get maskVisionaryDescription =>
      'Εμφάνιση του Visionary ως κανονική συνδρομή';

  @override
  String get hideVisionaryIdBadge => 'Απόκρυψη σήματος Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Απόκρυψη σήματος ID Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Κατάργηση του σήματος Visionary ID';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass από $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Εμφάνιση σήματος στο προφίλ μου';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Απόκρυψη του πότε αποκτήσατε το $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Απόκρυψη του αριθμού των Operator Pass που έχετε';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Μέγιστο 10MB. Συνιστάται: 512×512px. Οι κινούμενες εικόνες προφίλ (GIF) απαιτούν Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Προσαρμόστε το προφίλ σας με μια στατική ή κινούμενη εικόνα εξωφύλλου για να ξεχωρίζει.';

  @override
  String get getPlutonium => 'Αποκτήστε Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Το Plutonium δεν μπορεί να αγοραστεί σε αυτήν την έκδοση της εφαρμογής.';

  @override
  String get profilePreviewLabel => 'Προεπισκόπηση';

  @override
  String get profilePreviewMessage => 'Μήνυμα';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Μέλος του $productName από';
  }

  @override
  String get unclaimedAccountTitle => 'Μη διεκδικημένος λογαριασμός';

  @override
  String get unclaimedAccountDescription =>
      'Ο λογαριασμός σας δεν έχει διεκδικηθεί ακόμη. Χωρίς email και κωδικό πρόσβασης, μπορεί να χάσετε την πρόσβαση. Διεκδικήστε τον λογαριασμό σας τώρα για να τον ασφαλίσετε.';

  @override
  String get claimAccount => 'Διεκδίκηση λογαριασμού';

  @override
  String get profileTypeLabel => 'Τύπος προφίλ';

  @override
  String get profileTypeGlobal => 'Γενικό προφίλ';

  @override
  String get profileTypeGuildDescription =>
      'Επεξεργάζεστε το προφίλ σας για αυτήν την κοινότητα. Αυτό το προφίλ θα είναι ορατό μόνο σε αυτήν την κοινότητα και θα υπερισχύει του καθολικού σας προφίλ.';

  @override
  String get communityNicknameLabel => 'Ψευδώνυμο κοινότητας';

  @override
  String get perGuildPremiumUpsellText =>
      'Η προσαρμογή του avatar, του banner, του χρώματος τόνου και της περιγραφής σας για μεμονωμένες κοινότητες απαιτεί Plutonium. Το ψευδώνυμο και οι αντωνυμίες της κοινότητας είναι δωρεάν για όλους.';

  @override
  String get avatarModeInherit => 'Χρήση καθολικού προφίλ';

  @override
  String get avatarModeCustom => 'Χρήση προσαρμοσμένης εικόνας';

  @override
  String get avatarModeUnset => 'Να μην εμφανίζεται';

  @override
  String get profileSavedToast => 'Το προφίλ ενημερώθηκε';

  @override
  String get sudoTitle => 'Επαληθεύστε την ταυτότητά σας';

  @override
  String get sudoDescription =>
      'Αυτή η ενέργεια απαιτεί επαλήθευση για να συνεχιστεί.';

  @override
  String get sudoAuthenticatorCode => 'Κωδικός ελέγχου ταυτότητας';

  @override
  String get sudoMethodPassword => 'Κωδικός πρόσβασης';

  @override
  String get sudoMethodTotp => 'Εφαρμογή ελέγχου ταυτότητας';

  @override
  String get sudoVerificationFailed => 'Η επαλήθευση απέτυχε. Δοκιμάστε ξανά.';

  @override
  String get sudoWrongPassword =>
      'Ο κωδικός πρόσβασης είναι λάθος. Δοκιμάστε ξανά.';

  @override
  String get sudoEmailCodeSend => 'Αποστολή κωδικού με email';

  @override
  String get sudoEmailCodeSent =>
      'Στείλαμε έναν 6ψήφιο κωδικό στη διεύθυνση email σας.';

  @override
  String get sudoEmailCodeLabel => 'Κωδικός από το email';

  @override
  String get sudoEmailCodeResend => 'Αποστολή νέου κωδικού';

  @override
  String get sudoSsoReauthHint =>
      'Συνδεθείτε ξανά για να επιβεβαιώσετε ότι είστε εσείς.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Σύνδεση ξανά';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Σύνδεση με $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Συνδέθηκες σε διαφορετικό λογαριασμό. Συνδέσου με τον λογαριασμό που χρησιμοποιείς εδώ.';

  @override
  String get sudoPasskeyUnavailable =>
      'Τα κλειδιά πρόσβασης από αυτήν την παρουσία δεν λειτουργούν σε αυτήν την εφαρμογή. Χρησιμοποιήστε την εφαρμογή ελέγχου ταυτότητας ή έναν εφεδρικό κωδικό, ή επιβεβαιώστε από το web.';

  @override
  String get securityAccountTitle => 'Λογαριασμός';

  @override
  String get securityAccountDescription =>
      'Διαχειριστείτε το email, τον κωδικό πρόσβασης και τις ρυθμίσεις του λογαριασμού σας';

  @override
  String get securitySectionTitle => 'Ασφάλεια';

  @override
  String get securitySectionDescription =>
      'Προστατέψτε τον λογαριασμό σας με έλεγχο ταυτότητας δύο παραγόντων και κλειδιά πρόσβασης';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Προστατέψτε τον λογαριασμό σας με έλεγχο ταυτότητας δύο παραγόντων';

  @override
  String get securityLoginEmailSectionTitle => 'Ρυθμίσεις email';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Διαχειριστείτε τη διεύθυνση email που χρησιμοποιείτε για να συνδεθείτε στο $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Διεύθυνση email';

  @override
  String get securityLoginNoEmailSet => 'Δεν έχει οριστεί διεύθυνση email';

  @override
  String get securityLoginChangeEmail => 'Αλλαγή email';

  @override
  String get securityLoginAddEmail => 'Προσθήκη email';

  @override
  String get securityLoginReveal => 'Αποκάλυψη';

  @override
  String get securityLoginHide => 'Απόκρυψη';

  @override
  String get securityLoginPasswordSectionTitle => 'Κωδικός πρόσβασης';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Αλλάξτε τον κωδικό πρόσβασής σας για να διατηρήσετε τον λογαριασμό σας ασφαλή';

  @override
  String get securityLoginCurrentPasswordLabel => 'Τρέχων κωδικός πρόσβασης';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Τελευταία αλλαγή: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Τελευταία αλλαγή: Ποτέ';

  @override
  String get securityLoginNoPasswordSet => 'Δεν έχει οριστεί κωδικός πρόσβασης';

  @override
  String get securityLoginChangePassword => 'Αλλαγή κωδικού πρόσβασης';

  @override
  String get securityLoginSetPassword => 'Ορισμός κωδικού πρόσβασης';

  @override
  String get passwordChangeTitle => 'Αλλαγή κωδικού πρόσβασης';

  @override
  String get passwordChangeIntroDescription =>
      'Θα στείλουμε έναν κωδικό επαλήθευσης στη διεύθυνση email σας για να επιβεβαιώσουμε την ταυτότητά σας πριν αλλάξετε τον κωδικό πρόσβασής σας.';

  @override
  String get passwordChangeStart => 'Έναρξη';

  @override
  String get passwordChangeVerifyTitle => 'Επαληθεύστε το email σας';

  @override
  String get passwordChangeVerifyDescription =>
      'Εισαγάγετε τον κωδικό επαλήθευσης που στάλθηκε στη διεύθυνση email σας.';

  @override
  String get passwordChangeVerificationCode => 'Κωδικός επαλήθευσης';

  @override
  String get passwordChangeVerify => 'Επαλήθευση';

  @override
  String get passwordChangeNewPasswordTitle => 'Ορισμός νέου κωδικού πρόσβασης';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Εισαγάγετε τον νέο κωδικό πρόσβασής σας παρακάτω.';

  @override
  String get passwordChangeNewPassword => 'Νέος κωδικός πρόσβασης';

  @override
  String get passwordChangeConfirmPassword =>
      'Επιβεβαίωση νέου κωδικού πρόσβασης';

  @override
  String get passwordChangeSubmit => 'Αλλαγή κωδικού πρόσβασης';

  @override
  String get passwordChangeSuccess => 'Ο κωδικός πρόσβασης άλλαξε';

  @override
  String get passwordChangePasswordsDoNotMatch =>
      'Οι κωδικοί πρόσβασης δεν ταιριάζουν';

  @override
  String get passwordChangeInvalidCode => 'Μη έγκυρος ή ληγμένος κωδικός';

  @override
  String get emailChangeTitle => 'Αλλαγή email';

  @override
  String get emailChangeIntroDescription =>
      'Θα στείλουμε κωδικούς επαλήθευσης για να επιβεβαιώσουμε την ταυτότητά σας πριν αλλάξετε τη διεύθυνση email σας.';

  @override
  String get emailChangeStart => 'Έναρξη';

  @override
  String get emailChangeVerifyOriginalTitle => 'Επαλήθευση Τρέχοντος Email';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Εισαγάγετε τον κωδικό επαλήθευσης που στάλθηκε στην τρέχουσα διεύθυνση email σας.';

  @override
  String get emailChangeNewEmailTitle => 'Εισαγάγετε νέο email';

  @override
  String get emailChangeNewEmailDescription =>
      'Εισαγάγετε τη νέα διεύθυνση email που θέλετε να χρησιμοποιήσετε.';

  @override
  String get emailChangeNewEmailLabel => 'Νέο email';

  @override
  String get emailChangeNewEmailSubmit => 'Αποστολή κωδικού επαλήθευσης';

  @override
  String get emailChangeVerifyNewTitle => 'Επαλήθευση Νέου Email';

  @override
  String get emailChangeVerifyNewDescription =>
      'Εισαγάγετε τον κωδικό επαλήθευσης που στάλθηκε στη νέα διεύθυνση email σας.';

  @override
  String get emailChangeSuccess => 'Το email άλλαξε';

  @override
  String get emailChangeInvalidCode => 'Μη έγκυρος ή ληγμένος κωδικός';

  @override
  String get resend => 'Επανάληψη αποστολής';

  @override
  String resendCountdown(int seconds) {
    return 'Επαναποστολή ($seconds δευτ.)';
  }

  @override
  String get verificationCode => 'Κωδικός επαλήθευσης';

  @override
  String get verify => 'Επαλήθευση';

  @override
  String get enable => 'Ενεργοποίηση';

  @override
  String get disable => 'Απενεργοποίηση';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get securityTfaSectionTitle => 'Έλεγχος ταυτότητας δύο παραγόντων';

  @override
  String get securityTfaSectionDescription =>
      'Πρόσθεσε ένα επιπλέον επίπεδο ασφαλείας στον λογαριασμό σου';

  @override
  String get securityTfaAuthenticatorApp => 'Εφαρμογή Επαλήθευσης';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Ο έλεγχος ταυτότητας δύο παραγόντων είναι ενεργοποιημένος';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Χρησιμοποιήστε μια εφαρμογή ελέγχου ταυτότητας για να δημιουργήσετε κωδικούς για έλεγχο ταυτότητας δύο παραγόντων';

  @override
  String get securityTfaBackupCodes => 'Εφεδρικοί κωδικοί';

  @override
  String get securityTfaBackupCodesDescription =>
      'Προβολή και διαχείριση των εφεδρικών κωδικών σας για ανάκτηση λογαριασμού';

  @override
  String get securityTfaViewCodes => 'Προβολή κωδικών';

  @override
  String get securityPasskeysSectionTitle => 'Κλειδιά πρόσβασης';

  @override
  String get securityPasskeysSectionDescription =>
      'Χρησιμοποιήστε κλειδιά πρόσβασης για σύνδεση χωρίς κωδικό πρόσβασης και έλεγχο ταυτότητας δύο παραγόντων';

  @override
  String get securityPasskeysRegistered => 'Καταχωρισμένα κλειδιά πρόσβασης';

  @override
  String get securityPasskeysNone => 'Δεν έχουν καταχωρηθεί κλειδιά πρόσβασης';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'κλειδιά πρόσβασης',
      one: 'κλειδί πρόσβασης',
    );
    return '$count $_temp0 καταχωρημένα (μέγιστο 10)';
  }

  @override
  String get securityPasskeysAdd => 'Προσθήκη κλειδιού πρόσβασης';

  @override
  String securityPasskeysAdded(String date) {
    return 'Προστέθηκε: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Τελευταία χρήση: $date';
  }

  @override
  String get securityPasskeysRename => 'Μετονομασία';

  @override
  String get securityPasskeysDeleteTitle => 'Διαγραφή κλειδιού πρόσβασης';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Είστε σίγουροι ότι θέλετε να διαγράψετε το κλειδί πρόσβασης \"$name\";';
  }

  @override
  String get securityPasskeyNameTitle => 'Ονομασία κλειδιού πρόσβασης';

  @override
  String get securityPasskeyNameLabel => 'Όνομα κλειδιού πρόσβασης';

  @override
  String get securityPasskeyNameHint =>
      'π.χ. YubiKey, iPhone, υπολογιστής εργασίας';

  @override
  String get securityClaimTitle => 'Λειτουργίες ασφαλείας';

  @override
  String get securityClaimDescription =>
      'Διεκδικήστε τον λογαριασμό σας για να αποκτήσετε πρόσβαση σε λειτουργίες ασφαλείας, όπως έλεγχος ταυτότητας δύο παραγόντων και κλειδιά πρόσβασης.';

  @override
  String get securityVerifyEmailRequired =>
      'Πρέπει να επαληθεύσετε τη διεύθυνση email σας πριν μπορέσετε να ρυθμίσετε τον έλεγχο ταυτότητας δύο παραγόντων ή τα κλειδιά πρόσβασης.';

  @override
  String get totpEnableTitle => 'Ρύθμιση Εφαρμογής Επαλήθευσης';

  @override
  String get totpEnableDescription =>
      'Σαρώστε τον κωδικό QR με την εφαρμογή επαλήθευσης για να δημιουργήσετε κωδικούς για τον έλεγχο ταυτότητας δύο παραγόντων.';

  @override
  String get totpEnableCodeLabel => 'Κωδικός';

  @override
  String get totpEnableCodeHint =>
      'Εισαγάγετε τον 6ψήφιο κωδικό από την εφαρμογή επαλήθευσης';

  @override
  String get totpEnableSuccess =>
      'Ο έλεγχος ταυτότητας δύο παραγόντων έχει ενεργοποιηθεί';

  @override
  String get totpDisableTitle => 'Κατάργηση εφαρμογής ελέγχου ταυτότητας';

  @override
  String get totpDisableDescription =>
      'Εισαγάγετε τον 6ψήφιο κωδικό από την εφαρμογή επαλήθευσης για να απενεργοποιήσετε τον έλεγχο ταυτότητας δύο παραγόντων.';

  @override
  String get totpDisableSuccess =>
      'Ο έλεγχος ταυτότητας δύο παραγόντων απενεργοποιήθηκε';

  @override
  String get backupCodesTitle => 'Εφεδρικοί κωδικοί';

  @override
  String get backupCodesWarning =>
      'Αν χάσετε την πρόσβαση στην εφαρμογή επαλήθευσης και δεν έχετε αυτούς τους κωδικούς, θα αποκλειστείτε μόνιμα από τον λογαριασμό σας. Κατεβάστε ή αντιγράψτε τους τώρα και αποθηκεύστε τους κάπου με ασφάλεια.';

  @override
  String get backupCodesCopy => 'Αντιγραφή';

  @override
  String get backupCodesCopied =>
      'Οι κωδικοί εφεδρείας αντιγράφηκαν στο πρόχειρο';

  @override
  String get backupCodesAcknowledge =>
      'Έχω κατεβάσει ή αντιγράψει τους κωδικούς εφεδρείας μου και τους έχω αποθηκεύσει σε ασφαλές μέρος.';

  @override
  String get backupCodesDone => 'Τέλος';

  @override
  String get dangerZoneSectionTitle => 'Επικίνδυνη ζώνη';

  @override
  String get dangerZoneSectionDescription =>
      'Μη αναστρέψιμες και καταστροφικές ενέργειες';

  @override
  String get dangerZoneDisableTitle => 'Απενεργοποίηση λογαριασμού';

  @override
  String get dangerZoneDisableDescription =>
      'Απενεργοποιήστε προσωρινά τον λογαριασμό σας. Μπορείτε να τον επανενεργοποιήσετε αργότερα συνδεόμενοι ξανά.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Διαγράψτε τον λογαριασμό και τα προσωπικά σας δεδομένα. Μπορείτε να διαγράψετε και τα μηνύματά σας.';

  @override
  String get dangerZoneDeleteIntro =>
      'Ο λογαριασμός, το προφίλ και τα προσωπικά σας δεδομένα διαγράφονται. Τα μηνύματα που δεν διαγράφετε παραμένουν εκεί που τα στείλατε, χωρίς το όνομα ή το προφίλ σας.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Διαγραφή και των μηνυμάτων μου';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Διαγράφει κάθε μήνυμα που στείλατε σε DM, ομαδικές συνομιλίες και κοινότητες, μαζί με τον λογαριασμό σας.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Για να κρατήσετε ένα αντίγραφο των δεδομένων σας, ζητήστε πρώτα μια εξαγωγή από τον $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Διαγραφή σε 14 ημέρες';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Μπορείτε να την ακυρώσετε συνδεόμενοι μέσα σε αυτές τις 14 ημέρες.';

  @override
  String get dangerZoneDeleteSchedule => 'Προγραμματισμός διαγραφής';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Ο λογαριασμός σας διαγράφεται μετά την περίοδο αναμονής αυτής της παρουσίας. Αν συνδεθείτε πριν από τότε, η διαγραφή ακυρώνεται.';

  @override
  String get dangerZoneDeleteNow => 'Διαγραφή τώρα';

  @override
  String get dangerZoneDeleteNowConfirmTitle =>
      'Διαγραφή του λογαριασμού σας τώρα;';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Ο λογαριασμός σας διαγράφεται αμέσως και δεν μπορεί να ανακτηθεί.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Η συνδρομή σας στο Plutonium χρεώνεται από την Apple. Η διαγραφή του λογαριασμού σας δεν την ακυρώνει, οπότε ακυρώστε την πρώτα στο App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Η συνδρομή σας στο Plutonium χρεώνεται από το Google Play. Η διαγραφή του λογαριασμού σας δεν την ακυρώνει, οπότε ακυρώστε την πρώτα στο Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Η απενεργοποίηση του λογαριασμού σας θα σας αποσυνδέσει από όλες τις συνεδρίες. Μπορείτε να ενεργοποιήσετε ξανά τον λογαριασμό σας οποιαδήποτε στιγμή κάνοντας ξανά είσοδο.';

  @override
  String get dangerZoneDeleteTitle => 'Διαγραφή λογαριασμού';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Δεν είναι δυνατή η διαγραφή λογαριασμού';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Είστε ιδιοκτήτης αυτών των κοινοτήτων. Διαγράψτε καθεμία ή μεταβιβάστε την σε άλλο μέλος πριν διαγράψετε τον λογαριασμό σας.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Πατήστε μια κοινότητα για να ανοίξετε τις ρυθμίσεις της. Η «Διαγραφή κοινότητας» βρίσκεται στο κάτω μέρος. Για να τη μεταβιβάσετε, ανοίξτε τα «Μέλη», πατήστε ένα μέλος, πατήστε τις τρεις τελείες στο προφίλ του και επιλέξτε «Μεταβίβαση ιδιοκτησίας».';

  @override
  String get claimAccountTitle => 'Διεκδικήστε τον λογαριασμό σας';

  @override
  String get claimAccountDescription =>
      'Διεκδικήστε τον λογαριασμό σας προσθέτοντας ένα email και έναν κωδικό πρόσβασης. Θα στείλουμε έναν κωδικό επαλήθευσης για να επιβεβαιώσουμε το email σας πριν ολοκληρώσουμε τη διαδικασία.';

  @override
  String get claimAccountEmailLabel => 'Email';

  @override
  String get claimAccountPasswordLabel => 'Κωδικός πρόσβασης';

  @override
  String get claimAccountSendCode => 'Αποστολή κωδικού';

  @override
  String get claimAccountVerifyDescription =>
      'Εισάγετε τον κωδικό που στείλαμε στο email σας για να το επαληθεύσετε. Ο κωδικός πρόσβασής σας θα οριστεί μόλις επιβεβαιωθεί ο κωδικός επαλήθευσης.';

  @override
  String get claimAccountSuccess => 'Ο λογαριασμός διεκδικήθηκε με επιτυχία';

  @override
  String get genericError => 'Προέκυψε ένα σφάλμα';

  @override
  String get networkErrorMessage =>
      'Κάτι πήγε στραβά. Παρακαλώ, προσπαθήστε ξανά.';

  @override
  String get invalidCode => 'Μη έγκυρος κωδικός';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count χρόνια',
      one: 'πριν από $count χρόνο',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count μήνες',
      one: 'πριν από $count μήνα',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count ημέρες',
      one: 'πριν από $count ημέρα',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count ώρες',
      one: 'πριν από $count ώρα',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count λεπτά',
      one: 'πριν από $count λεπτό',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count εβδομάδες',
      one: 'πριν από $count εβδομάδα',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'σε $count λεπτά',
      one: 'σε $count λεπτό',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'σε $count ώρες',
      one: 'σε $count ώρα',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'σε $count ημέρες',
      one: 'σε $count ημέρα',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'σε $count εβδομάδες',
      one: 'σε $count εβδομάδα',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'σε $count μήνες',
      one: 'σε $count μήνα',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'σε $count χρόνια',
      one: 'σε $count χρόνο',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'μόλις τώρα';

  @override
  String get authorizedAppsTitle => 'Εξουσιοδοτημένες εφαρμογές';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Αυτές οι εφαρμογές έχουν λάβει πρόσβαση στον λογαριασμό σας $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle =>
      'Δεν υπάρχουν εξουσιοδοτημένες εφαρμογές';

  @override
  String get authorizedAppsEmptyDescription =>
      'Δεν έχετε εξουσιοδοτήσει καμία εφαρμογή να έχει πρόσβαση στον λογαριασμό σας.';

  @override
  String get authorizedAppsLoadError =>
      'Αποτυχία φόρτωσης εξουσιοδοτημένων εφαρμογών';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Εξουσιοδοτήθηκε στις $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Παραχωρημένες άδειες';

  @override
  String get authorizedAppsRevoke => 'Ανάκληση';

  @override
  String get authorizedAppsRevokeTitle => 'Ανάκληση πρόσβασης εφαρμογής';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Είστε σίγουροι ότι θέλετε να ανακαλέσετε την πρόσβαση για το $appName; Αυτή η εφαρμογή δεν θα έχει πλέον πρόσβαση στον λογαριασμό σας.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Πρόσβαση στις βασικές πληροφορίες του προφίλ σας (όνομα χρήστη, avatar κ.λπ.)';

  @override
  String get authorizedAppsScopeEmail => 'Προβολή της διεύθυνσης email σας';

  @override
  String get authorizedAppsScopeGuilds =>
      'Δείτε τις κοινότητες στις οποίες είστε μέλος';

  @override
  String get authorizedAppsScopeConnections =>
      'Δείτε τους συνδεδεμένους λογαριασμούς σας';

  @override
  String get authorizedAppsScopeBot =>
      'Προσθήκη bot σε μια κοινότητα με τα ζητούμενα δικαιώματα';

  @override
  String get authorizedAppsScopeAdmin =>
      'Πρόσβαση σε διαχειριστικά σημεία πρόσβασης';

  @override
  String get applicationsTitle => 'Εφαρμογές';

  @override
  String get applicationsCreate => 'Δημιουργία εφαρμογής';

  @override
  String get applicationsCreateSubmit => 'Δημιουργία';

  @override
  String get applicationsCreateClaimTooltip =>
      'Διεκδικήστε τον λογαριασμό σας για να δημιουργήσετε εφαρμογές.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Διαβάστε την τεκμηρίωση ($domain)';
  }

  @override
  String get applicationsLoadError =>
      'Δεν είναι δυνατή η φόρτωση των εφαρμογών';

  @override
  String get applicationsLoadErrorDescription =>
      'Έλεγξε τη σύνδεσή σου και δοκίμασε ξανά.';

  @override
  String get applicationsEmptyTitle => 'Δεν υπάρχουν εφαρμογές ακόμα';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Δημιουργήστε την πρώτη σας εφαρμογή για να ξεκινήσετε με το $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Δημιουργήθηκε $date';
  }

  @override
  String get applicationsName => 'Όνομα εφαρμογής';

  @override
  String get applicationsNameHint => 'Η εφαρμογή μου';

  @override
  String get applicationsNameRequired => 'Απαιτείται όνομα εφαρμογής';

  @override
  String get applicationsBackToList => 'Επιστροφή στη λίστα';

  @override
  String get applicationsDetailLoadError =>
      'Δεν ήταν δυνατή η φόρτωση αυτής της εφαρμογής';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Δοκιμάστε ξανά ή επιστρέψτε στη λίστα εφαρμογών.';

  @override
  String get applicationsId => 'Αναγνωριστικό εφαρμογής';

  @override
  String get applicationsCopyId => 'Αντιγραφή ID';

  @override
  String get applicationsSecretsTitle => 'Μυστικά και token';

  @override
  String get applicationsSecretsDescription =>
      'Κράτησέ τα ασφαλή. Η αναδημιουργία θα διακόψει τις υπάρχουσες ενσωματώσεις.';

  @override
  String get applicationsClientSecret => 'Μυστικό πελάτη';

  @override
  String get applicationsBotToken => 'Token bot';

  @override
  String get applicationsRegenerate => 'Αναδημιουργία';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Να δημιουργηθεί ξανά το μυστικό πελάτη;';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Να δημιουργηθεί ξανά το διακριτικό του bot;';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Η αναδημιουργία θα ακυρώσει το τρέχον μυστικό. Ενημερώστε κάθε κώδικα που χρησιμοποιεί την παλιά τιμή.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Η αναδημιουργία θα ακυρώσει το τρέχον διακριτικό. Ενημερώστε κάθε κώδικα που χρησιμοποιεί την παλιά τιμή.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Το μυστικό του πελάτη ανανεώθηκε. Ενημερώστε κάθε κώδικα που χρησιμοποιεί το παλιό μυστικό.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Το bot token ανανεώθηκε. Ενημερώστε κάθε κώδικα που χρησιμοποιεί το παλιό token.';

  @override
  String get applicationsRegenerateFailed =>
      'Δεν ήταν δυνατή η ανανέωση του μυστικού κλειδιού';

  @override
  String get applicationsInfoTitle => 'Πληροφορίες εφαρμογής';

  @override
  String get applicationsInfoDescription =>
      'Βασικές ρυθμίσεις και επιτρεπόμενα URI ανακατεύθυνσης.';

  @override
  String get applicationsPublicBot => 'Δημόσιο bot';

  @override
  String get applicationsPublicBotDescription =>
      'Να επιτρέπεται σε οποιονδήποτε να προσκαλεί αυτό το bot στις κοινότητές του.';

  @override
  String get applicationsRequireCodeGrant =>
      'Απαίτηση εκχώρησης κωδικού OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Απαιτεί URI ανακατεύθυνσης και κωδικό εξουσιοδότησης κατά την πρόσκληση αυτού του bot.';

  @override
  String get applicationsRedirectUris => 'URI ανακατεύθυνσης';

  @override
  String get applicationsAddRedirect => 'Προσθήκη ανακατεύθυνσης';

  @override
  String get applicationsDeleteRedirect => 'Διαγραφή διεύθυνσης ανακατεύθυνσης';

  @override
  String get applicationsBotProfileTitle => 'Προφίλ bot';

  @override
  String get applicationsBotProfileDescription =>
      'Εικόνα προφίλ, ετικέτα και λεπτομέρειες εμπλουτισμένου προφίλ για το bot σας.';

  @override
  String get applicationsBotAvatar => 'Εικόνα προφίλ bot';

  @override
  String get applicationsUsernameRequired => 'Απαιτείται όνομα χρήστη';

  @override
  String get applicationsUsernameTooLong =>
      'Το όνομα χρήστη πρέπει να έχει έως 32 χαρακτήρες';

  @override
  String get applicationsUsernameInvalid =>
      'Το όνομα χρήστη μπορεί να περιέχει μόνο γράμματα, αριθμούς και κάτω παύλες';

  @override
  String get applicationsBotUsername => 'Όνομα χρήστη bot';

  @override
  String get applicationsDiscriminator => 'Διακριτικό';

  @override
  String get applicationsBotBio => 'Βιογραφικό bot';

  @override
  String get applicationsBotBioHint =>
      'Ένα εξυπηρετικό bot που κάνει καταπληκτικά πράγματα!';

  @override
  String get applicationsNoBotBanner => 'Χωρίς banner bot';

  @override
  String get applicationsFriendlyBot => 'Φιλικό bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Να επιτρέπεται στους χρήστες να στέλνουν αιτήματα φιλίας σε αυτό το bot για μη αυτόματη έγκριση.';

  @override
  String get applicationsManualFriendApproval =>
      'Να απαιτείται μη αυτόματη έγκριση φιλίας';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Τα αιτήματα φιλίας προς αυτό το bot χρειάζονται μη αυτόματη έγκριση.';

  @override
  String get applicationsOauthBuilderTitle => 'Δημιουργία URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Δημιουργήστε μια διεύθυνση URL εξουσιοδότησης με πεδία εφαρμογής και δικαιώματα.';

  @override
  String get applicationsScopes => 'Δικαιώματα πρόσβασης';

  @override
  String get applicationsRedirectUri => 'URI ανακατεύθυνσης';

  @override
  String get applicationsSelectRedirectUri => 'Επιλέξτε ένα URI ανακατεύθυνσης';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Απαιτείται URI ανακατεύθυνσης, επειδή αυτό το bot απαιτεί εκχώρηση κωδικού OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Το URI ανακατεύθυνσης απαιτείται όταν δεν χρησιμοποιείται μόνο το πεδίο εφαρμογής του bot.';

  @override
  String get applicationsBotPermissions => 'Δικαιώματα bot';

  @override
  String get applicationsAuthorizeUrl => 'URL εξουσιοδότησης';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Επιλέξτε πεδία εφαρμογής (και URI ανακατεύθυνσης, αν χρειάζεται)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Αντιγραφή URL εξουσιοδότησης';

  @override
  String get applicationsCopiedUrl =>
      'Αντιγράφηκε η διεύθυνση URL στο πρόχειρο';

  @override
  String get applicationsDangerTitle => 'Επικίνδυνη ζώνη';

  @override
  String get applicationsDangerSubtitle =>
      'Αυτή η ενέργεια δεν μπορεί να αναιρεθεί. Με την κατάργηση της εφαρμογής διαγράφεται και το bot της.';

  @override
  String get applicationsDangerHelper =>
      'Μόλις διαγραφεί, η εφαρμογή και τα διαπιστευτήριά της καταργούνται οριστικά.';

  @override
  String get applicationsDelete => 'Διαγραφή εφαρμογής';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Είστε βέβαιοι ότι θέλετε να διαγράψετε το $name; Αυτή η ενέργεια δεν μπορεί να αναιρεθεί. Όλα τα σχετικά δεδομένα, συμπεριλαμβανομένου του χρήστη bot, θα διαγραφούν οριστικά.';
  }

  @override
  String get applicationsDeleteFailed =>
      'Δεν ήταν δυνατή η διαγραφή της εφαρμογής';

  @override
  String get applicationsUpdated => 'Η εφαρμογή ενημερώθηκε';

  @override
  String get applicationsNoChanges => 'Δεν υπάρχουν αλλαγές για αποθήκευση';

  @override
  String get applicationsSearchBots => 'Εφαρμογές και bot';

  @override
  String get applicationsSearchBotsDescription =>
      'Δημιουργία και διαχείριση εφαρμογών και bot για τον λογαριασμό σας';

  @override
  String get applicationsSearchInfoDescription =>
      'Επεξεργασία βασικών στοιχείων εφαρμογής και URI ανακατεύθυνσης';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Επεξεργασία του avatar, της ετικέτας, του βιογραφικού, του banner και της συμπεριφοράς αιτήματος φιλίας του bot';

  @override
  String get applicationsSearchOauthDescription =>
      'Δημιουργία URL εξουσιοδότησης με πεδία εφαρμογής, ανακατευθύνσεις και δικαιώματα bot';

  @override
  String get applicationsSearchSecretsDescription =>
      'Προβολή και αναδημιουργία μυστικών πελάτη και bot tokens';

  @override
  String get applicationsSearchBotsKeyword => 'Bot';

  @override
  String get applicationsSearchDocumentation => 'Τεκμηρίωση';

  @override
  String get blockedUsersTitle => 'Μπλοκαρισμένοι χρήστες';

  @override
  String get blockedUsersDescription =>
      'Οι μπλοκαρισμένοι χρήστες δεν μπορούν να σας στείλουν αιτήματα φιλίας ούτε απευθείας μηνύματα.';

  @override
  String get blockedUsersEmptyTitle => 'Κανένας μπλοκαρισμένος χρήστης';

  @override
  String get blockedUsersEmptyDescription =>
      'Δεν έχετε μπλοκάρει κανέναν ακόμα.';

  @override
  String get blockedUsersLoadError =>
      'Αδυναμία φόρτωσης μπλοκαρισμένων χρηστών';

  @override
  String get blockedUsersUnblock => 'Ξεμπλοκάρισμα';

  @override
  String get blockedUsersUnblockTitle => 'Ξεμπλοκάρισμα χρήστη';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Είστε σίγουροι ότι θέλετε να ξεμπλοκάρετε τον/την $username;';
  }

  @override
  String get blockedUsersCopyTag => 'Αντιγραφή ονόματος χρήστη';

  @override
  String get blockedUsersCopyId => 'Αντιγραφή αναγνωριστικού χρήστη';

  @override
  String get userProfileLoadError => 'Αδυναμία φόρτωσης προφίλ';

  @override
  String get userProfileLoading => 'Φόρτωση προφίλ';

  @override
  String get userProfileRetry => 'Δοκιμάστε ξανά';

  @override
  String get userProfileMessage => 'Μήνυμα';

  @override
  String get userProfileVoiceCall => 'Φωνητική κλήση';

  @override
  String get userProfileVideoCall => 'Βιντεοκλήση';

  @override
  String get userProfileEditProfile => 'Επεξεργασία προφίλ';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Προσωπικό $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Ομάδα Κοινότητας $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Συνεργάτης $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Κυνηγός σφαλμάτων $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Συνδρομητής $premiumProductFullName από $date';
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
    return '$productName Visionary από $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Αναγνωριστικό Visionary #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Κοινοί φίλοι ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Κοινές κοινότητες ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Κοινοί φίλοι';

  @override
  String get userProfileMutualCommunitiesTitle => 'Κοινές κοινότητες';

  @override
  String get userProfileNoMutualFriends => 'Δεν βρέθηκαν κοινοί φίλοι.';

  @override
  String get userProfileNoMutualCommunities =>
      'Δεν βρέθηκαν κοινές κοινότητες.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Ψευδώνυμο: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Άνοιγμα DM';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Μπλοκάρατε τον χρήστη $username. Δεν θα μπορείτε να στείλετε μηνύματα εκτός αν τον ξεμπλοκάρετε.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Ξεμπλοκάρισμα';

  @override
  String get userProfileOpenDm => 'Άνοιγμα DM';

  @override
  String get userProfileNoteTitle => 'Σημείωση';

  @override
  String get userProfileNoteVisibility => '(ορατό μόνο σε εσάς)';

  @override
  String get userProfileNoteSave => 'Αποθήκευση';

  @override
  String get userProfileNoteDelete => 'Διαγραφή';

  @override
  String get userProfileMemberSince => 'Μέλος από';

  @override
  String get userProfileAboutMe => 'Σχετικά με εμένα';

  @override
  String get userProfileRoles => 'Ρόλοι';

  @override
  String get memberRoleAdd => 'Προσθήκη ρόλου';

  @override
  String memberRoleRemove(String roleName) {
    return 'Κατάργηση ρόλου $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Αυτός ο χρήστης δεν έχει ρόλους σε αυτήν την κοινότητα.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Δεν υπάρχουν ρόλοι ακόμα. Προσθέστε ρόλους στο $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Δεν υπάρχουν διαθέσιμοι ρόλοι';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Δεν υπάρχουν ρόλοι για ανάθεση σε αυτήν την κοινότητα αυτήν τη στιγμή, αλλά μπορείτε να δημιουργήσετε έναν νέο ρόλο στο $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Ρυθμίσεις κοινότητας';

  @override
  String get guildSettingsRolesTab => 'Ρόλοι';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Τοπική ώρα';

  @override
  String get profileLocalTimeSettingsTitle => 'Τοπική ώρα προφίλ';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Ορίστε τη ζώνη ώρας σας μία φορά, ώστε το $productName να διατηρεί ενημερωμένη την τρέχουσα μετατόπιση ώρας UTC όταν αλλάζει η θερινή ώρα. Άλλοι χρήστες μπορούν να δουν μόνο τη μετατόπιση ώρας UTC και όχι το ακριβές αναγνωριστικό της ζώνης ώρας σας.';
  }

  @override
  String get profileLocalTimeEditButton => 'Επεξεργασία τοπικής ώρας προφίλ';

  @override
  String get profileLocalTimeTimezoneLabel => 'Ζώνη ώρας';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Επιλέξτε τη ζώνη ώρας που χρησιμοποιεί το $productName για να υπολογίσει την απόκλιση UTC και να εμφανίσει την τοπική ώρα στο προφίλ σας.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Αναζήτηση ζωνών ώρας';

  @override
  String get profileLocalTimeNotSet => 'Δεν έχει οριστεί';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Οι άλλοι χρήστες μπορούν να δουν μόνο την τρέχουσα μετατόπιση ώρας UTC όταν επιλέγετε να μοιραστείτε την τοπική ώρα του προφίλ σας. Δεν βλέπουν το ακριβές αναγνωριστικό της ζώνης ώρας σας, όπως $timezoneIdentifierExample. Το $productName αποθηκεύει αυτό το αναγνωριστικό μόνο για να ενημερώνεται αυτόματα η μετατόπιση όταν αλλάζει η θερινή ώρα.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Όλοι';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Να επιτρέπεται σε οποιονδήποτε μπορεί να δει το πλήρες προφίλ σας να βλέπει την τοπική σας ώρα';

  @override
  String get profileLocalTimePrivacyFriends => 'Φίλοι';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Να επιτρέπεται στους φίλους σας να βλέπουν την τοπική ώρα του προφίλ σας';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Μέλη κοινότητας';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Να επιτρέπεται στα μέλη των κοινοτήτων σας να βλέπουν την τοπική ώρα του προφίλ σας';

  @override
  String get userProfileSameTimeAsYou => 'Ίδια ώρα με εσάς';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration μπροστά από εσάς';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration πίσω από εσάς';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ώρες',
      one: '$hours ώρα',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes λεπτά',
      one: '$minutes λεπτό',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ώρες',
      one: '$hours ώρα',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes λεπτά',
      one: '$minutes λεπτό',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Αντιγραφή ονόματος χρήστη';

  @override
  String get userProfileCopyUserId => 'Αντιγραφή αναγνωριστικού χρήστη';

  @override
  String get userProfileViewMainProfile => 'Προβολή Κύριου Προφίλ';

  @override
  String get userProfileViewCommunityProfile => 'Προβολή προφίλ κοινότητας';

  @override
  String get userProfileBlockUser => 'Μπλοκάρισμα χρήστη';

  @override
  String get userProfileUnblockUser => 'Ξεμπλοκάρισμα χρήστη';

  @override
  String get userProfileRemoveFriend => 'Κατάργηση φίλου';

  @override
  String get userProfileBlockConfirmTitle => 'Μπλοκάρισμα χρήστη';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Είστε σίγουροι ότι θέλετε να μπλοκάρετε τον χρήστη $username;';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Ξεμπλοκάρισμα χρήστη';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Είστε σίγουροι ότι θέλετε να ξεμπλοκάρετε τον χρήστη $username;';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Κατάργηση φίλου';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Είστε σίγουροι ότι θέλετε να αφαιρέσετε τον χρήστη $username από φίλο;';
  }

  @override
  String get userProfileFailedSaveNote => 'Αποτυχία αποθήκευσης σημείωσης';

  @override
  String get userProfileChangeNickname => 'Αλλαγή ψευδώνυμου';

  @override
  String get userProfileKick => 'Αποβολή';

  @override
  String get userProfileBan => 'Αποκλεισμός';

  @override
  String get userProfileTimeout => 'Προσωρινός περιορισμός';

  @override
  String get userProfileRemoveTimeout => 'Κατάργηση προσωρινού περιορισμού';

  @override
  String get userProfileTransferOwnership => 'Μεταβίβαση ιδιοκτησίας';

  @override
  String get userProfileReportMessage => 'Αναφορά μηνύματος';

  @override
  String get userProfileReportUserProfile => 'Αναφορά προφίλ';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Αποβολή του $username;';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Είστε σίγουροι ότι θέλετε να αποβάλετε τον χρήστη $username; Μπορεί να επανέλθει με νέα πρόσκληση.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle =>
      'Αφαίρεση αποκλεισμού μηνυμάτων;';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Η αφαίρεση του αποκλεισμού μηνυμάτων θα επιτρέψει στον/στην $username να στέλνει μηνύματα, να αντιδρά και να συμμετέχει ξανά σε φωνητικά κανάλια.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Μεταφορά ιδιοκτησίας;';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Μεταφορά ιδιοκτησίας αυτής της κοινότητας στον/στην $username; Αυτό είναι αμετάκλητο και θα χάσετε όλα τα δικαιώματα διαχειριστή.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Αποκλεισμός $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Διάρκεια αποκλεισμού';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Προσαρμοσμένη διάρκεια (δευτερόλεπτα)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Οποιαδήποτε τιμή από $min έως $max δευτερόλεπτα';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Διαγραφή ιστορικού μηνυμάτων';

  @override
  String get userProfileBanDeleteNone => 'Να μην διαγραφεί τίποτα';

  @override
  String get userProfileBanDelete24h => 'Τελευταίες 24 ώρες';

  @override
  String get userProfileBanDelete7d => 'Τελευταίες 7 ημέρες';

  @override
  String get userProfileBanReasonLabel => 'Λόγος (προαιρετικό)';

  @override
  String get userProfileBanReasonHint =>
      'Πληκτρολογήστε έναν λόγο για τον αποκλεισμό';

  @override
  String get userProfileBanSubmit => 'Αποκλεισμός μέλους';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Αποκλεισμός μηνυμάτων $username';
  }

  @override
  String get userProfileTimeoutDurationLabel =>
      'Διάρκεια προσωρινού περιορισμού';

  @override
  String get userProfileTimeoutSubmit => 'Αποκλεισμός μηνυμάτων μέλους';

  @override
  String get userProfileNicknameLabel => 'Ψευδώνυμο';

  @override
  String get userProfileNicknameHint => 'Εισαγάγετε ένα ψευδώνυμο';

  @override
  String get userProfileNicknameSave => 'Αποθήκευση';

  @override
  String userProfileKickSuccess(String username) {
    return 'Ο/Η $username αποβλήθηκε';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Ο/Η $username αποκλείστηκε';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Ο/Η $username αποκλείστηκε από μηνύματα';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Αφαιρέθηκε ο αποκλεισμός μηνυμάτων για τον/την $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Το ψευδώνυμο ενημερώθηκε';

  @override
  String get userProfileTransferSuccess => 'Η ιδιοκτησία μεταβιβάστηκε';

  @override
  String get durationPermanent => 'Μόνιμη';

  @override
  String get duration60Seconds => '60 δευτερόλεπτα';

  @override
  String get duration5Minutes => '5 λεπτά';

  @override
  String get duration10Minutes => '10 λεπτά';

  @override
  String get duration1Hour => '1 ώρα';

  @override
  String get duration12Hours => '12 ώρες';

  @override
  String get duration1Day => '1 ημέρα';

  @override
  String get duration3Days => '3 ημέρες';

  @override
  String get duration5Days => '5 ημέρες';

  @override
  String get duration1Week => '1 εβδομάδα';

  @override
  String get duration2Weeks => '2 εβδομάδες';

  @override
  String get duration1Month => '1 μήνας';

  @override
  String get durationCustom => 'Προσαρμοσμένο…';

  @override
  String typingIndicatorOne(String name) {
    return 'Ο/Η $name γράφει...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return 'Ο/Η $name1 και ο/η $name2 γράφουν...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return 'Ο/Η $name1, ο/η $name2 και ο/η $name3 γράφουν...';
  }

  @override
  String get typingIndicatorMultiple => 'Αρκετά άτομα πληκτρολογούν...';

  @override
  String get typingIndicatorHandful =>
      'Μια χούφτα πολεμιστές πληκτρολογίου συγκεντρώνονται...';

  @override
  String get typingIndicatorSymphony =>
      'Μια συμφωνία από χτυπήματα πλήκτρων βρίσκεται σε εξέλιξη...';

  @override
  String get typingIndicatorFiesta =>
      'Είναι ένα ξεκάθαρο πάρτι πληκτρολόγησης εδώ μέσα';

  @override
  String get typingIndicatorApocalypse =>
      'Ουάου, είναι μια αποκάλυψη πληκτρολόγησης';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Χαιρόμαστε που είσαι εδώ, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Καλώς ήρθες, $username! Νιώσε σαν στο σπίτι σου.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Γεια σου, $username! Χαρά μας που σε έχουμε εδώ.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Γεια σου, $username! Μπες όποτε θέλεις.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Γεια σου $username, χαρά μας που σε βλέπουμε εδώ!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Γεια σου, $username! Ελπίζουμε να περάσεις όμορφα.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Γεια σου, $username, καλώς ήρθες!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Χαιρόμαστε που τα κατάφερες, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Καλώς όρισες, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Καλώς ήρθες, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Καλώς ήρθες, $username! Χαιρόμαστε που είσαι εδώ.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Καλώς ήρθες, $username! Ελπίζουμε να περάσεις όμορφα εδώ.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Καλώς ήρθες, $username! Η επόμενη συνομιλία σου ξεκινά εδώ.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Καλώς ήρθες, $username. Χαιρόμαστε που σε έχουμε στην παρέα μας.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Χαιρόμαστε που σε βλέπουμε, $username! Καλώς ήρθες.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Ήρθες, $username! Χαρά μας που σε έχουμε μαζί μας.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Καλώς ήρθες, $username! Ας ξεκινήσουμε.';
  }

  @override
  String get relativeTimeShortNow => 'τώρα';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countλ',
      one: '$countλ',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countω',
      one: '$countω',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countη',
      one: '$countη',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countμ',
      one: '$countμ',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countχ',
      one: '$countχ',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Οι συσκευές μου';

  @override
  String get linkedDevicesDescription =>
      'Δείτε όλες τις συσκευές που είναι συνδεδεμένες στον λογαριασμό σας. Ανακαλέστε τυχόν συνεδρίες που δεν αναγνωρίζετε.';

  @override
  String get linkedDevicesCurrentDevice => 'Τρέχουσα συσκευή';

  @override
  String get linkedDevicesOtherDevices => 'Άλλες συσκευές';

  @override
  String get linkedDevicesEnterSelection => 'Είσοδος Λειτουργίας Επιλογής';

  @override
  String get linkedDevicesExitSelection => 'Έξοδος Λειτουργίας Επιλογής';

  @override
  String get linkedDevicesSelectAll => 'Επιλογή όλων';

  @override
  String get linkedDevicesClearSelection => 'Κατάργηση επιλογής';

  @override
  String get linkedDevicesRevokeTooltip => 'Ανάκληση συσκευής';

  @override
  String get linkedDevicesSignOutAll =>
      'Αποσύνδεση από όλες τις άλλες συσκευές';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Αποσύνδεση $count συσκευών',
      one: 'Αποσύνδεση $count συσκευής',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Αποσύνδεση $count συσκευών',
      one: 'Αποσύνδεση $count συσκευής',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Αποσύνδεση από όλες τις άλλες συσκευές';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Αυτό θα αποσυνδέσει τις επιλεγμένες συσκευές από τον λογαριασμό σας. Θα χρειαστεί να συνδεθείτε ξανά σε αυτές τις συσκευές.',
      one:
          'Αυτό θα αποσυνδέσει την επιλεγμένη συσκευή από τον λογαριασμό σας. Θα χρειαστεί να συνδεθείτε ξανά σε αυτήν τη συσκευή.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Αυτό θα αποσυνδέσει τις επιλεγμένες συσκευές από τον λογαριασμό σας. Θα χρειαστεί να συνδεθείτε ξανά σε αυτές τις συσκευές.';

  @override
  String get linkedDevicesSignOutConfirm => 'Συνέχεια';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Θα χρειαστεί να συνδεθείτε ξανά σε όλες τις αποσυνδεδεμένες συσκευές';

  @override
  String get linkedDevicesLoadErrorTitle => 'Σφάλμα δικτύου';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Αντιμετωπίζουμε πρόβλημα σύνδεσης με τον χωροχρόνο. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Συσκευές ανακλήθηκαν',
      one: 'Συσκευή ανακλήθηκε',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Δεν ήταν δυνατή η αποσύνδεση. Δοκιμάστε ξανά.';

  @override
  String get linkedDevicesUnknownOs => 'Άγνωστο ΛΣ';

  @override
  String get linkedDevicesUnknownPlatform => 'Άγνωστη Πλατφόρμα';

  @override
  String get linkedDevicesViewDetails => 'Προβολή λεπτομερειών';

  @override
  String get linkedDevicesDetailsTitle => 'Λεπτομέρειες συσκευής';

  @override
  String get linkedDevicesDetailsDevice => 'Συσκευή';

  @override
  String get linkedDevicesDetailsClient => 'Εφαρμογή';

  @override
  String get linkedDevicesDetailsLocation => 'Τοποθεσία';

  @override
  String get linkedDevicesDetailsIp => 'Διεύθυνση IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'Τελευταία χρήση';

  @override
  String get linkedDevicesCurrentSession => 'Τρέχουσα συνεδρία';

  @override
  String get linkedDevicesUnknown => 'Άγνωστο';

  @override
  String slowmodeLabel(String duration) {
    return '$duration αργή λειτουργία';
  }

  @override
  String get slowmodeTooltipActive =>
      'Είστε σε αργή λειτουργία. Παρακαλώ περιμένετε πριν στείλετε άλλο μήνυμα.';

  @override
  String get slowmodeTooltipImmune =>
      'Η αργή λειτουργία είναι ενεργή, αλλά είστε άνοσος.';

  @override
  String get slowmodeStatusEnabled => 'Η αργή λειτουργία είναι ενεργοποιημένη';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Η αργή λειτουργία είναι ενεργή ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Η αργή λειτουργία έχει οριστεί σε $durationLabel, αλλά εσείς εξαιρείστε.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Η αργή λειτουργία έχει οριστεί σε $durationLabel. Περιμένετε πριν στείλετε άλλο μήνυμα.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Η αργή λειτουργία έχει οριστεί σε $durationLabel για αυτό το κανάλι.';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Δεν μπορείτε να στείλετε μηνύματα σε αυτό το κανάλι.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Ανακοινώσεις συστήματος από το προσωπικό του $productName. Δεν μπορείτε να απαντήσετε εδώ.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Η ανταλλαγή μηνυμάτων έχει προσωρινά τεθεί σε παύση σε αυτήν την κοινότητα.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Είστε σε προσωρινό περιορισμό. Η ανταλλαγή μηνυμάτων, οι αντιδράσεις και η φωνή έχουν τεθεί σε παύση μέχρι να λήξει ο περιορισμός.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Πρέπει να διεκδικήσετε τον λογαριασμό σας για να στείλετε μηνύματα σε αυτήν την κοινότητα.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Πρέπει να επαληθεύσετε το email σας για να στείλετε μηνύματα σε αυτήν την κοινότητα.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Ο λογαριασμός σας είναι πολύ καινούριος για να στέλνετε μηνύματα σε αυτήν την κοινότητα.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Δεν είστε μέλος αυτής της κοινότητας για αρκετό καιρό ώστε να στέλνετε μηνύματα.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Επαλήθευση email';

  @override
  String get accountLimitedNotice =>
      'Η αποστολή μηνυμάτων από τον λογαριασμό σας είναι σε παύση. Ελέγξτε το email σας: ένα γρήγορο βήμα αρκεί για να συνεχίσετε.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Το SMS μου δεν έφτασε';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Στείλτε email στο $supportEmail και ένα άτομο της ομάδας μας θα ελέγξει τον λογαριασμό σας. Μπορείτε επίσης να απαντήσετε στο email που σας στείλαμε.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Χώρα όπου βρίσκεστε';

  @override
  String get messagingPausedHelpCopyDetails => 'Αντιγραφή στοιχείων';

  @override
  String get messagingPausedHelpEmailSupport => 'Email στην υποστήριξη';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID λογαριασμού: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Όνομα χρήστη: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Δημιουργία λογαριασμού: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Χώρα: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Αυτά τα αρχεία είναι πολύ μεγάλα για να σταλούν μαζί';

  @override
  String get chatAttachmentDropToUpload => 'Αφήστε αρχεία για μεταφόρτωση';

  @override
  String get chatAttachmentDropToSend => 'Αφήστε αρχεία για αποστολή τώρα';

  @override
  String get voiceMessageTitle => 'Φωνητικό μήνυμα';

  @override
  String get voiceMessageHoldHint =>
      'Κράτα πατημένο για εγγραφή. Σύρε προς τα σκουπίδια για διαγραφή, σύρε προς τα πάνω για κλείδωμα ή άφησε για αποστολή.';

  @override
  String get voiceMessageDiscard => 'Απόρριψη φωνητικού μηνύματος';

  @override
  String get voiceMessageSend => 'Αποστολή φωνητικού μηνύματος';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Δεν είναι δυνατή η έναρξη εγγραφής. Επιτρέψτε την πρόσβαση στο μικρόφωνο.';

  @override
  String get voiceMessageMicInUse =>
      'Αποχωρήστε από την φωνητική κλήση για να ηχογραφήσετε ένα φωνητικό μήνυμα.';

  @override
  String get voiceMessageRecordingFailed =>
      'Η εγγραφή απέτυχε. Δοκιμάστε ξανά.';

  @override
  String get voiceMessageSendFailed =>
      'Δεν είναι δυνατή η αποστολή φωνητικού μηνύματος. Δοκιμάστε ξανά.';

  @override
  String get voiceMessagePlay => 'Αναπαραγωγή';

  @override
  String get voiceMessagePause => 'Παύση';

  @override
  String get voiceMessageSeekForward => 'Προώθηση';

  @override
  String get voiceMessageSeekBackward => 'Μετακίνηση προς τα πίσω';

  @override
  String get chatAttachmentEditTitle => 'Επεξεργασία συνημμένου';

  @override
  String get chatAttachmentFilenameLabel => 'Όνομα αρχείου';

  @override
  String get chatAttachmentDescriptionLabel => 'Περιγραφή';

  @override
  String get chatAttachmentDescriptionHint => 'Προαιρετικό εναλλακτικό κείμενο';

  @override
  String get chatAttachmentSpoilerLabel => 'Σήμανση ως spoiler';

  @override
  String get chatAttachmentRemove => 'Κατάργηση συνημμένου';

  @override
  String get chatAttachmentDownload => 'Λήψη';

  @override
  String get chatAttachmentDownloadedToast => 'Αποθηκεύτηκε στις φωτογραφίες';

  @override
  String get chatAttachmentDownloadFailedToast => 'Αδυναμία λήψης συνημμένου';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return 'Το $productName χρειάζεται πρόσβαση στη βιβλιοθήκη φωτογραφιών σας για να αποθηκεύσει αυτό το συνημμένο.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Το συνημμένο έληξε';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Εμφάνιση ($count γραμμές)',
      one: 'Εμφάνιση ($count γραμμή)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Σύμπτυξη ($count γραμμές)',
      one: 'Σύμπτυξη ($count γραμμή)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Εμφάνιση ($count γραμμές)',
      one: 'Εμφάνιση ($count γραμμή)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Σύμπτυξη ($count γραμμές)',
      one: 'Σύμπτυξη ($count γραμμή)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count γραμμές απομένουν)',
      one: '... ($count γραμμή απομένει)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count γραμμές απομένουν)',
      one: '... ($count γραμμή απομένει)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Προβολή όλου του αρχείου';

  @override
  String get chatTextualPreviewChangeLanguage => 'Αλλαγή γλώσσας';

  @override
  String get chatTextualPreviewSearchLanguage => 'Αναζήτηση γλώσσας…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Επισήμανση σύνταξης';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Δεν βρέθηκαν αποτελέσματα';

  @override
  String get chatTextualPreviewMoreOptions => 'Περισσότερες επιλογές';

  @override
  String get chatTextualPreviewWrapText => 'Αναδίπλωση κειμένου';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Το αρχείο είναι πολύ μεγάλο για ενσωματωμένη προεπισκόπηση (όριο $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Δεν είναι δυνατή η φόρτωση της προεπισκόπησης.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Απλό κείμενο';

  @override
  String get chatTextualPreviewCopy => 'Αντιγραφή';

  @override
  String get chatAttachmentSourceGallery => 'Συλλογή';

  @override
  String get chatAttachmentSourceCamera => 'Κάμερα';

  @override
  String get chatAttachmentSourceBrowse => 'Περιήγηση αρχείων';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Αποκάλυψη spoiler';

  @override
  String get matureMediaRevealButton => 'Αποκάλυψη';

  @override
  String get matureMediaRevealLabel => 'Εμφάνιση ευαίσθητων πολυμέσων';

  @override
  String get matureMediaAppLockedLabel =>
      'Τα ευαίσθητα πολυμέσα είναι κρυφά σε iPhone και iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Τα ευαίσθητα πολυμέσα είναι κρυφά για τον λογαριασμό σας.';

  @override
  String get matureContentTitle => 'Περιεχόμενο για ενήλικες';

  @override
  String get matureCommunityTitle => 'Κοινότητα ενηλίκων';

  @override
  String get matureCategoryTitle => 'Κατηγορία ενηλίκων';

  @override
  String get matureChannelTitle => 'Κανάλι ενηλίκων';

  @override
  String get communityContentWarningTitle =>
      'Προειδοποίηση περιεχομένου κοινότητας';

  @override
  String get categoryContentWarningTitle =>
      'Προειδοποίηση περιεχομένου κατηγορίας';

  @override
  String get channelContentWarningTitle =>
      'Προειδοποίηση περιεχομένου καναλιού';

  @override
  String get defaultContentWarningBody => 'Περιέχει ευαίσθητο περιεχόμενο.';

  @override
  String get matureCommunityBody =>
      'Αυτή η κοινότητα έχει επισημανθεί για περιεχόμενο ενηλίκων και ενδέχεται να περιέχει υλικό που μπορεί να είναι ακατάλληλο για ορισμένους χρήστες.';

  @override
  String get matureCategoryBody =>
      'Αυτή η κατηγορία έχει επισημανθεί για περιεχόμενο ενηλίκων και ενδέχεται να περιέχει υλικό που μπορεί να είναι ακατάλληλο για ορισμένους χρήστες.';

  @override
  String get matureChannelBody =>
      'Αυτό το κανάλι έχει επισημανθεί για περιεχόμενο ενηλίκων και ενδέχεται να περιέχει υλικό που μπορεί να είναι ακατάλληλο για ορισμένους χρήστες.';

  @override
  String get matureVoiceChannelBody =>
      'Αυτό το φωνητικό κανάλι έχει επισημανθεί για ενήλικο περιεχόμενο και ενδέχεται να περιέχει υλικό που μπορεί να είναι ακατάλληλο για ορισμένους χρήστες.';

  @override
  String get matureLinkChannelBody =>
      'Αυτό το κανάλι συνδέσμου έχει επισημανθεί για περιεχόμενο ενηλίκων και ενδέχεται να ανοίξει υλικό που μπορεί να είναι ακατάλληλο για ορισμένους χρήστες.';

  @override
  String get matureCommunityUnavailableBody =>
      'Αυτή η κοινότητα ενηλίκων δεν είναι διαθέσιμη στον λογαριασμό σας.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Turn on age-restricted communities and channels at $webAddress in your browser or in the desktop app. They stay hidden in the iOS app until you do.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Αυτή η κατηγορία ενηλίκων δεν είναι διαθέσιμη στον λογαριασμό σας.';

  @override
  String get matureChannelUnavailableBody =>
      'Αυτό το κανάλι ενηλίκων δεν είναι διαθέσιμο στον λογαριασμό σας.';

  @override
  String get matureContentAppLockedBody =>
      'Το περιεχόμενο 18+ είναι απενεργοποιημένο σε iPhone και iPad. Για να βλέπετε εδώ κοινότητες και κανάλια με σήμανση 18+, ανοίξτε το Fluxer στο web ή στην εφαρμογή για υπολογιστές, μεταβείτε στο «Απόρρητο» στις ρυθμίσεις σας και ενεργοποιήστε το «Να επιτρέπεται περιεχόμενο 18+ σε iPhone και iPad».';

  @override
  String get matureContentRegionLockedBody =>
      'Λόγω των νόμων για το περιεχόμενο για ενήλικες στην περιοχή σας, το περιεχόμενο για ενήλικες δεν είναι διαθέσιμο από εδώ.';

  @override
  String get matureMessageHiddenPreview => 'Μήνυμα σε κανάλι 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'Το Fluxer δεν είναι διαθέσιμο σε αυτόν τον λογαριασμό';

  @override
  String get ageRangeUnderMinimumBody =>
      'Το εύρος ηλικίας που κοινοποιεί ο Apple Account σας είναι κάτω από 13. Το Fluxer απευθύνεται μόνο σε άτομα 13 ετών και άνω.';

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
  String get matureContentProceedButton => 'Συνέχεια';

  @override
  String get matureContentUnderstandButton => 'Καταλαβαίνω';

  @override
  String get matureContentOpenLinkButton => 'Άνοιγμα συνδέσμου';

  @override
  String get sensitiveContentFriendDmLabel => 'Απευθείας μηνύματα από φίλους';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Απευθείας μηνύματα από άλλους';

  @override
  String get sensitiveContentGuildLabel => 'Μηνύματα σε κανάλια κοινότητας';

  @override
  String get sensitiveContentFilterShow => 'Εμφάνιση';

  @override
  String get sensitiveContentFilterBlur => 'Θάμπωμα';

  @override
  String get sensitiveContentFilterBlock => 'Αποκλεισμός';

  @override
  String get sensitiveContentResetButton => 'Επαναφορά';

  @override
  String get sensitiveContentSaveButton => 'Αποθήκευση';

  @override
  String get sensitiveContentAppLockedHint =>
      'Για να επιλέξετε «Εμφάνιση» εδώ, ανοίξτε το Fluxer στο web ή στην εφαρμογή για υπολογιστές, μεταβείτε στο «Απόρρητο» στις ρυθμίσεις σας και ενεργοποιήστε το «Να επιτρέπεται περιεχόμενο 18+ σε iPhone και iPad».';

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
      other: '$count αρχείων',
      one: '$count αρχείου',
    );
    return 'Μεταφόρτωση $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Λήγει στις $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Λήγει μεταξύ $start και $end';
  }

  @override
  String get connectionsTitle => 'Συνδέσεις';

  @override
  String connectionsDescription(String productName) {
    return 'Συνδέστε εξωτερικούς λογαριασμούς και τομείς στο προφίλ σας στο $productName. Οι επαληθευμένες συνδέσεις θα εμφανίζονται στο προφίλ σας για να τις δουν οι άλλοι.';
  }

  @override
  String get connectionsEmptyTitle => 'Δεν υπάρχουν συνδέσεις ακόμα';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Συνδέστε τον λογαριασμό σας στο Bluesky ή επαληθεύστε την ιδιοκτησία τομέα για να τους εμφανίσετε στο προφίλ σας.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Επαληθεύστε την ιδιοκτησία τομέα για να την εμφανίσετε στο προφίλ σας.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Τομέας';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Προσθήκη σύνδεσης Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Προσθήκη σύνδεσης τομέα';

  @override
  String get connectionEdit => 'Επεξεργασία';

  @override
  String get connectionRemove => 'Αφαίρεση';

  @override
  String get connectionVerifiedLabel => 'Αυτή η σύνδεση έχει επαληθευτεί.';

  @override
  String get connectionUnverifiedLabel =>
      'Αυτή η σύνδεση δεν έχει επαληθευτεί.';

  @override
  String get connectionAddTitle => 'Προσθήκη σύνδεσης';

  @override
  String get connectionTypeLabel => 'Τύπος σύνδεσης';

  @override
  String get connectionHandleLabel => 'Όνομα χρήστη';

  @override
  String get connectionDomainLabel => 'Τομέας';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Έχετε ήδη αυτήν τη σύνδεση.';

  @override
  String get connectionConnectBluesky => 'Σύνδεση με Bluesky';

  @override
  String get connectionContinue => 'Συνέχεια';

  @override
  String get connectionVerifyTitle => 'Επαλήθευση σύνδεσης';

  @override
  String get connectionVerifyInstructions =>
      'Χρησιμοποιήστε την παρακάτω εγγραφή για να αποδείξετε την ιδιοκτησία του τομέα.';

  @override
  String get connectionDnsRecordTitle => 'Εγγραφή DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Κεντρικός υπολογιστής';

  @override
  String get connectionDnsValueLabel => 'Τιμή';

  @override
  String get connectionCopyHost => 'Αντιγραφή κεντρικού υπολογιστή';

  @override
  String get connectionCopyValue => 'Αντιγραφή τιμής';

  @override
  String get connectionCopied => 'Αντιγράφηκε!';

  @override
  String get connectionTokenFileTitle => 'Παροχή του αρχείου token';

  @override
  String get connectionTokenFileDescription =>
      'Λήψη του **fluxer-verification** και τοποθέτησή του στον φάκελο **.well-known** ώστε να μπορούμε να επικυρώσουμε τον τομέα.';

  @override
  String get connectionTokenFileDownload => 'Λήψη fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Το αρχείο περιέχει το διακριτικό επαλήθευσης που θα ανακτήσουμε από το **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Αποθήκευση fluxer-verification';

  @override
  String get connectionVerifyButton => 'Επαλήθευση';

  @override
  String get connectionBack => 'Πίσω';

  @override
  String get connectionEditTitle => 'Επεξεργασία σύνδεσης';

  @override
  String get connectionEditDescription =>
      'Επίλεξε ποιος μπορεί να δει αυτήν τη σύνδεση στο προφίλ σου.';

  @override
  String get connectionVisibilityEveryone => 'Όλοι';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Να επιτρέπεται σε οποιονδήποτε να βλέπει αυτήν τη σύνδεση στο προφίλ σου';

  @override
  String get connectionVisibilityFriends => 'Φίλοι';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Να επιτρέπεται στους φίλους σας να βλέπουν αυτήν τη σύνδεση';

  @override
  String get connectionVisibilityCommunityMembers => 'Μέλη κοινότητας';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Να επιτρέπεται στα μέλη των κοινοτήτων στις οποίες ανήκετε να βλέπουν αυτήν τη σύνδεση';

  @override
  String get connectionRemoveTitle => 'Κατάργηση σύνδεσης';

  @override
  String get connectionRemoveDescription =>
      'Είστε σίγουροι ότι θέλετε να αφαιρέσετε αυτήν τη σύνδεση; Αυτή η ενέργεια δεν μπορεί να αναιρεθεί.';

  @override
  String get connectionRemoveConfirm => 'Αφαίρεση';

  @override
  String get connectionsLoadError => 'Αποτυχία φόρτωσης συνδέσεων';

  @override
  String get connectionsReorderError => 'Αποτυχία ενημέρωσης σειράς';

  @override
  String get connectionInitiateFailed =>
      'Δεν ήταν δυνατή η έναρξη της επαλήθευσης. Δοκιμάστε ξανά.';

  @override
  String get connectionVerifyFailed =>
      'Δεν ήταν δυνατή η επαλήθευση. Ελέγξτε την εγγραφή DNS και δοκιμάστε ξανά.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Δεν ήταν δυνατή η έναρξη της εξουσιοδότησης Bluesky.';

  @override
  String get connectionUpdateFailed =>
      'Δεν ήταν δυνατή η ενημέρωση της σύνδεσης';

  @override
  String get connectionRemoveFailed =>
      'Δεν ήταν δυνατή η αφαίρεση της σύνδεσης';

  @override
  String get connectionTokenSavedToast => 'Το fluxer-verification αποθηκεύτηκε';

  @override
  String get connectionTokenSaveFailedToast => 'Αποτυχία αποθήκευσης αρχείου';

  @override
  String get connectionEnterHandle => 'Εισαγάγετε έναν χειριστή Bluesky.';

  @override
  String get connectionEnterDomain => 'Εισαγάγετε έναν τομέα.';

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
  String get lookAndFeelThemeSectionTitle => 'Θέμα';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Επιλέξτε μεταξύ θέματος συστήματος, σκούρου, ανθρακί ή φωτεινού θέματος.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Υψηλό δυναμικό εύρος';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Έλεγχος του τρόπου εμφάνισης των εικόνων HDR σε οθόνες συμβατές με HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Πλήρες δυναμικό εύρος';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Εμφάνιση εικόνων HDR με πλήρη φωτεινότητα και χρωματική γκάμα.';

  @override
  String get lookAndFeelHdrStandardName => 'Τυπικό εύρος';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Τονική προσαρμογή των εικόνων HDR στο τυπικό εύρος, με μείωση της μέγιστης φωτεινότητας.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Λειτουργία οθόνης υψηλού δυναμικού εύρους';

  @override
  String get lookAndFeelThemeDark => 'Σκούρο θέμα';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Σκούρο θέμα (παλιό)';

  @override
  String get lookAndFeelThemeCoal => 'Θέμα Coal';

  @override
  String get lookAndFeelThemeLight => 'Ανοιχτό θέμα';

  @override
  String get lookAndFeelThemeSystem => 'Θέμα συστήματος';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Συγχρονισμός θέματος σε όλες τις συσκευές';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Όταν είναι ενεργοποιημένο, οι αλλαγές θέματος θα συγχρονίζονται σε όλες τις συσκευές σας. Όταν είναι απενεργοποιημένο, αυτή η συσκευή θα χρησιμοποιεί τη δική της ρύθμιση θέματος.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Το θέμα συστήματος απενεργοποιεί αυτόματα τον συγχρονισμό για να παρακολουθεί την προτίμηση του συστήματός σας σε αυτήν τη συσκευή.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Use Material You colors';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Tint the theme with your device\'s system colors.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Δεν ήταν δυνατός ο συγχρονισμός του θέματος στον λογαριασμό σας. Δοκιμάστε ξανά.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Χρώματα θέματος';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Προσαρμόστε μεμονωμένα χρώματα του θέματος για αυτήν τη συσκευή.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Επεξεργασία: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Συγχρονισμός με το Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Χρήση χρωμάτων από το Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Όταν είναι ενεργοποιημένο, οι αλλαγές χρωμάτων από το Theme Studio στην επιφάνεια εργασίας εφαρμόζονται σε αυτήν τη συσκευή. Όταν είναι απενεργοποιημένο, αυτή η συσκευή διατηρεί τα δικά της χρώματα.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Αποστολή αλλαγών χρωμάτων στο Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Όταν είναι ενεργοποιημένο, τα χρώματα που αλλάζετε εδώ συγχρονίζονται με το Theme Studio στις άλλες συσκευές σας. Όταν είναι απενεργοποιημένο, το Theme Studio στην επιφάνεια εργασίας διατηρεί τα δικά του χρώματα.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Οι αλλαγές χρωμάτων από το Theme Studio στην επιφάνεια εργασίας δεν θα εφαρμόζονται σε αυτήν τη συσκευή.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Βασικά χρώματα';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Αν έχετε ορίσει ταπετσαρία συνομιλίας, δεν θα βλέπετε αυτό το χρώμα.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Επαναφορά όλων των χρωμάτων για: $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Επαναφορά χρωμάτων θέματος;';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Αυτό αφαιρεί τις προσαρμοσμένες ρυθμίσεις χρωμάτων σας για: $mode σε αυτήν τη συσκευή.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Επωνυμία και κουμπιά';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces =>
      'Συνομιλία και μηνύματα';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Πλευρικές μπάρες και πλοήγηση';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Κείμενο';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Κεφαλίδες';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Κατάσταση';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Ενσωματώσεις και αναφορές';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts =>
      'Τόνοι έμφασης και ειδοποιήσεις';

  @override
  String get lookAndFeelThemeColorsGroupControls =>
      'Επιφάνειες και στοιχεία ελέγχου';

  @override
  String get lookAndFeelChatFontScalingTitle =>
      'Μέγεθος γραμματοσειράς συνομιλίας';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Προσαρμόστε το μέγεθος γραμματοσειράς στην περιοχή συνομιλίας.';

  @override
  String get lookAndFeelChatFontSizeLabel =>
      'Μέγεθος γραμματοσειράς συνομιλίας';

  @override
  String get lookAndFeelAppZoomTitle => 'Επίπεδο ζουμ εφαρμογής';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Προσαρμόστε το επίπεδο ζουμ της εφαρμογής.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Ταπετσαρία συνομιλίας';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Επίλεξε ένα φόντο για τη συνομιλία. Αυτό παραμένει σε αυτήν τη συσκευή.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Αυτή η ρύθμιση παραμένει σε αυτήν τη συσκευή';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Η ταπετσαρία συνομιλίας αποθηκεύεται μόνο σε αυτήν τη συσκευή και δεν συγχρονίζεται με άλλες συσκευές.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Προεπιλογή';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Προσαρμοσμένη εικόνα';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Αστρικό πεδίο';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Χρώμα $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Ντεγκραντέ $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Σκίαση ταπετσαρίας';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Δεν ήταν δυνατή η ρύθμιση αυτής της εικόνας ως ταπετσαρία σας.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Μηνύματα';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Επίλεξε πώς θα εμφανίζονται τα μηνύματα στα κανάλια συνομιλίας.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Διάστημα μεταξύ ομάδων μηνυμάτων';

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
      'Λειτουργία εμφάνισης μηνυμάτων';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Άνετη';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Ευρύχωρη διάταξη με σαφή οπτικό διαχωρισμό μεταξύ των μηνυμάτων.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Συμπαγής';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Μεγιστοποιεί τον αριθμό των ορατών μηνυμάτων με ελάχιστα κενά.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Απόκρυψη avatar χρηστών';

  @override
  String get lookAndFeelInterfaceTitle => 'Διεπαφή';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Προσαρμόστε στοιχεία και συμπεριφορές της διεπαφής.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Ενδείξεις πληκτρολόγησης στη λίστα καναλιών';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Επιλέξτε πώς εμφανίζονται οι ενδείξεις πληκτρολόγησης στη λίστα καναλιών όταν κάποιος πληκτρολογεί σε ένα κανάλι.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Ένδειξη πληκτρολόγησης + avatar';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Εμφάνιση ένδειξης πληκτρολόγησης με avatar χρηστών στη λίστα καναλιών';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Μόνο ένδειξη πληκτρολόγησης';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Να εμφανίζεται μόνο η ένδειξη πληκτρολόγησης χωρίς avatar';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Κρυφό';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Να μην εμφανίζονται οι ενδείξεις πληκτρολόγησης στη λίστα καναλιών';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Εμφάνιση πληκτρολόγησης στο επιλεγμένο κανάλι';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Όταν είναι απενεργοποιημένο (προεπιλογή), οι ενδείξεις πληκτρολόγησης δεν θα εμφανίζονται στο κανάλι που βλέπετε αυτήν τη στιγμή.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'γενικό';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Υποδείξεις πληκτρολογίου';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Ελέγξτε αν οι υποδείξεις συντομεύσεων πληκτρολογίου εμφανίζονται στα εργαλεία.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Απόκρυψη υποδείξεων πληκτρολογίου στα εργαλεία';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Όταν είναι ενεργοποιημένο, οι ετικέτες συντομεύσεων αποκρύπτονται στα αναδυόμενα παράθυρα εργαλείων.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Πλευρική μπάρα κοινότητας';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Ρυθμίστε πώς η πλευρική μπάρα κοινότητας εμφανίζει άμεσα μηνύματα.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count κοινότητες είναι προσωρινά μη διαθέσιμες λόγω δυσλειτουργίας πυκνωτή ροής.',
      one:
          '$count κοινότητα είναι προσωρινά μη διαθέσιμη λόγω δυσλειτουργίας πυκνωτή ροής.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Η κοινότητα είναι προσωρινά μη διαθέσιμη';

  @override
  String get guildUnavailableDescription => 'Κάτι πήγε στραβά. Το διορθώνουμε.';

  @override
  String get guildNotFoundTitle => 'Αυτή δεν είναι η κοινότητα που ψάχνετε.';

  @override
  String get guildNotFoundDescription =>
      'Η κοινότητα που ψάχνετε μπορεί να έχει διαγραφεί ή να μην έχετε πρόσβαση σε αυτήν.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Η κοινότητα $communityName είναι προς το παρόν προσβάσιμη μόνο σε μέλη του προσωπικού του $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'προσωρινά μη διαθέσιμο';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Σύμπτυξη DM σε φάκελο';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Όταν είναι ενεργοποιημένο, τα μη αναγνωσμένα DM στην πλευρική μπάρα κοινότητας συμπτύσσονται σε έναν φάκελο στο κουμπί $productName. Κάντε κλικ στο κουμπί $productName ενώ βρίσκεστε στη σελίδα DM για να επεκτείνετε ή να συμπτύξετε τον φάκελο.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Άνοιγμα κοινοτήτων στο τελευταίο σας κανάλι';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Πατώντας μια κοινότητα μεταβαίνετε απευθείας στο τελευταίο κανάλι που είδατε εκεί. Σύρετε προς τα δεξιά για να δείτε τη λίστα καναλιών της.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Λίστα καναλιών';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Ελέγξτε τη συμπεριφορά της ένδειξης μη αναγνωσμένων μηνυμάτων για τα κανάλια σε σίγαση στις λίστες καναλιών.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Εμφάνιση ένδειξης μη αναγνωσμένων στα κανάλια σε σίγαση';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Όταν είναι ενεργοποιημένη, τα κανάλια σε σίγαση εμφανίζουν μια αχνή ένδειξη μη αναγνωσμένων στην αριστερή πλευρά. Οι αναφορές εξακολουθούν να εμφανίζονται ανεξάρτητα από αυτήν τη ρύθμιση.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Ενεργοί τώρα';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Ελέγξτε πώς εμφανίζονται οι Ενεργοί τώρα σε όλη την εφαρμογή.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Εμφάνιση \"Ενεργός τώρα\" στην αρχική οθόνη';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Εμφάνιση \"Ενεργός τώρα\" στην αρχική οθόνη για να βλέπεις φίλους που είναι ενεργοί σε φωνητική συνομιλία. Θα δεις μια προεπισκόπηση, το περιβάλλον του καναλιού, ποιος είναι ήδη εκεί και έναν γρήγορο τρόπο να συμμετάσχεις.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Αγαπημένα';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Ελέγξτε την ορατότητα των αγαπημένων σε όλη την εφαρμογή.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Ενεργοποίηση αγαπημένων';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Όταν είναι ενεργοποιημένη, μπορείτε να προσθέσετε κανάλια στα αγαπημένα σας και θα εμφανίζονται στην ενότητα Αγαπημένα. Όταν είναι απενεργοποιημένη, όλα τα στοιχεία διεπαφής που σχετίζονται με τα αγαπημένα (κουμπιά, στοιχεία μενού) θα είναι κρυφά. Τα υπάρχοντα αγαπημένα σας θα διατηρηθούν.';

  @override
  String get favoritesTitle => 'Αγαπημένα';

  @override
  String get favoritesEmptyTitle => 'Δεν υπάρχουν ακόμη αγαπημένα';

  @override
  String get favoritesEmptyDescription =>
      'Καρφιτσώστε κανάλια από την κεφαλίδα συνομιλίας για να τα κρατήσετε εδώ.';

  @override
  String get favoritesWelcomeTitle => 'Καλώς ήρθατε στα αγαπημένα';

  @override
  String get favoritesWelcomeDescription =>
      'Ο προσωπικός σας χώρος για γρήγορη πρόσβαση σε κανάλια, DM και ομάδες που αγαπάτε. Πατήστε το αστεράκι σε οποιοδήποτε κανάλι για να το προσθέσετε εδώ.';

  @override
  String get favoritesWelcomeTip =>
      'Δεν είναι για εσάς; Απενεργοποιήστε το όποτε θέλετε.';

  @override
  String get favoritesDisableButton => 'Απενεργοποίηση αγαπημένων';

  @override
  String get favoritesAddedToast => 'Προστέθηκε στα αγαπημένα';

  @override
  String get favoritesRemovedToast => 'Αφαιρέθηκε από τα αγαπημένα';

  @override
  String get favoritesHiddenToast => 'Τα Αγαπημένα αποκρύφτηκαν';

  @override
  String get favoritesMute => 'Σίγαση αγαπημένων';

  @override
  String get favoritesUnmute => 'Κατάργηση σίγασης αγαπημένων';

  @override
  String get favoritesHeaderMenu => 'Μενού αγαπημένων';

  @override
  String get favoritesCreateCategory => 'Δημιουργία κατηγορίας';

  @override
  String get favoritesCategoryNameLabel => 'Όνομα κατηγορίας';

  @override
  String get favoritesHideMutedChannels => 'Απόκρυψη καναλιών σε σίγαση';

  @override
  String get favoritesShowMutedChannels => 'Εμφάνιση καναλιών σε σίγαση';

  @override
  String get favoritesSetNickname => 'Ορισμός ψευδωνύμου';

  @override
  String get favoritesNicknameLabel => 'Ψευδώνυμο';

  @override
  String get favoritesSaveNickname => 'Αποθήκευση ψευδωνύμου';

  @override
  String get favoritesMoveToCategory => 'Μετακίνηση στην κατηγορία';

  @override
  String get favoritesUncategorized => 'Χωρίς κατηγορία';

  @override
  String get favoritesOtherCategory => 'Άλλο';

  @override
  String get favoritesRemoveFromFavorites => 'Αφαίρεση από τα αγαπημένα';

  @override
  String get favoritesAddToFavorites => 'Προσθήκη στα αγαπημένα';

  @override
  String get favoritesAddToSavedMedia => 'Προσθήκη στα αποθηκευμένα πολυμέσα';

  @override
  String get favoritesRemoveFromSavedMedia =>
      'Αφαίρεση από τα αποθηκευμένα πολυμέσα';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Προσθήκη στα αγαπημένα GIF που αποθηκεύονται μόνο μέσω URL';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Αφαίρεση από τα αγαπημένα GIF που αποθηκεύονται μόνο μέσω URL';

  @override
  String get savedMediaAddTitle => 'Προσθήκη στα αποθηκευμένα πολυμέσα';

  @override
  String get savedMediaFormNameLabel => 'Όνομα';

  @override
  String get savedMediaFormNameHint => 'Τα τέλεια πολυμέσα μου';

  @override
  String get savedMediaFormAltTextLabel => 'Εναλλακτικό κείμενο';

  @override
  String get savedMediaFormAltTextHint => 'Περιγράψτε το στοιχείο πολυμέσων';

  @override
  String get savedMediaFormTagsLabel => 'Ετικέτες';

  @override
  String get savedMediaFormTagsHint => 'αστείο, αντίδραση, εργασία';

  @override
  String get savedMediaSaveError =>
      'Αδυναμία ενημέρωσης των αποθηκευμένων πολυμέσων.';

  @override
  String get savedMediaNameRequired => 'Απαιτείται όνομα.';

  @override
  String get savedMediaEdit => 'Επεξεργασία';

  @override
  String get savedMediaEditTitle => 'Επεξεργασία αποθηκευμένων πολυμέσων';

  @override
  String get savedMediaDeleteTitle => 'Διαγραφή αποθηκευμένων πολυμέσων';

  @override
  String savedMediaDeleteConfirm(String name) {
    return 'Αφαίρεση του «$name» από τα αποθηκευμένα πολυμέσα σας;';
  }

  @override
  String get savedMediaDeleteFailed =>
      'Δεν ήταν δυνατή η διαγραφή των αποθηκευμένων πολυμέσων.';

  @override
  String get savedMediaSearchHint => 'Αναζήτηση αποθηκευμένων πολυμέσων';

  @override
  String get savedMediaUnavailableTitle =>
      'Τα αποθηκευμένα πολυμέσα δεν είναι διαθέσιμα';

  @override
  String get savedMediaUnavailableBody => 'Δοκιμάστε ξανά σε λίγο.';

  @override
  String get savedMediaEmptyTitle => 'Δεν υπάρχουν αποθηκευμένα πολυμέσα';

  @override
  String get savedMediaEmptyBody =>
      'Αποθηκεύστε πολυμέσα από μηνύματα για να τα βλέπετε εδώ.';

  @override
  String get savedMediaNoResultsTitle => 'Κανένα αποτέλεσμα';

  @override
  String get savedMediaNoResultsBody =>
      'Δοκιμάστε έναν διαφορετικό όρο αναζήτησης ή φίλτρο.';

  @override
  String get savedMediaFilterAll => 'Όλα';

  @override
  String get savedMediaFilterImages => 'Εικόνες';

  @override
  String get savedMediaFilterVideos => 'Βίντεο';

  @override
  String get savedMediaFilterAudio => 'Ήχος';

  @override
  String get savedMediaFilterGifs => 'GIF';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'Πώς θέλεις να αποθηκεύουμε τα αγαπημένα σου GIF;';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Μπορείς να αποθηκεύεις τα αγαπημένα σου GIF ως αγαπημένα μόνο με URL ή να τα ανεβάσεις στα αποθηκευμένα μέσα σου. Διάλεξε αυτό που ταιριάζει στον τρόπο που τα χρησιμοποιείς. Μπορείς να το αλλάξεις οποιαδήποτε στιγμή στις Ρυθμίσεις > Για προχωρημένους > Μέσα.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'Αγαπημένα μόνο με URL (προεπιλογή): συγχρονίζονται σε όλες τις συσκευές σας, χωρίς μεταφόρτωση, δεν προσμετρώνται στα αποθηκευμένα μέσα. Το αρχικό μέσο μπορεί να εξαφανιστεί αν ο διακομιστής του το αφαιρέσει.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Αποθηκευμένα μέσα: μεταφορτωμένα, με δυνατότητα επισήμανσης, αναζήτησης και μόνιμα, αλλά μετρούν στο όριο των αποθηκευμένων μέσων σας.';

  @override
  String get gifFavoriteFirstTimeHint => 'Θα σας ρωτήσουμε μόνο μία φορά.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly => 'Χρήση μόνο URL (προτείνεται)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia =>
      'Χρήση αποθηκευμένων πολυμέσων';

  @override
  String get favoritesHideConfirmTitle => 'Απόκρυψη αγαπημένων';

  @override
  String get favoritesHideConfirmDescription =>
      'Αυτό θα αποκρύψει όλα τα στοιχεία διεπαφής που σχετίζονται με τα αγαπημένα, συμπεριλαμβανομένων των κουμπιών και των στοιχείων μενού. Τα υπάρχοντα αγαπημένα σας θα διατηρηθούν και μπορούν να ενεργοποιηθούν ξανά ανά πάσα στιγμή από τις Ρυθμίσεις > Για προχωρημένους > Εμφάνιση.';

  @override
  String get favoritesDirectMessageSubtitle => 'Απευθείας μήνυμα';

  @override
  String get messagesMediaDisplayGroupTitle => 'Εμφάνιση';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Ελέγξτε πώς εμφανίζονται τα μηνύματα, τα πολυμέσα και άλλο περιεχόμενο.';

  @override
  String get messagesMediaMediaGroupTitle => 'Πολυμέσα';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Προσαρμόστε τις προτιμήσεις μεγέθους πολυμέσων και τα κουμπιά.';

  @override
  String get messagesMediaInputGroupTitle => 'Εισαγωγή';

  @override
  String get messagesMediaInputGroupDescription =>
      'Προσαρμόστε τις ρυθμίσεις εισαγωγής μηνυμάτων.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Πλευρική γραμμή';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Ρυθμίστε πώς εμφανίζεται η πλευρική μπάρα της κοινότητας.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Απόκρυψη καναλιών σε σίγαση από προεπιλογή';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Αυτόματη απόκρυψη καναλιών σε σίγαση στην πλευρική μπάρα όταν εισέρχεστε σε νέες κοινότητες';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Να αποκρύπτονται τα κανάλια σε σίγαση από προεπιλογή;';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Οι νέες κοινότητες στις οποίες συμμετέχετε θα έχουν αυτόματα κρυφά τα κανάλια σε σίγαση. Θέλετε να εφαρμόσετε αυτήν τη ρύθμιση και σε όλες τις υπάρχουσες κοινότητές σας;';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Να μην αποκρύπτονται πλέον τα κανάλια σε σίγαση από προεπιλογή;';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Οι νέες κοινότητες στις οποίες συμμετέχετε δεν θα έχουν πλέον κρυμμένα αυτόματα τα κανάλια σε σίγαση. Θέλετε επίσης να εμφανίζονται τα κανάλια σε σίγαση σε όλες τις υπάρχουσες κοινότητές σας;';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Εφαρμογή σε όλες τις κοινότητες';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Εμφάνιση σε όλες τις κοινότητες';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Μόνο νέες κοινότητες';

  @override
  String get messagesMediaDisplaySectionTitle => 'Εμφάνιση πολυμέσων';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Ελέγξτε πώς εμφανίζονται εικόνες, βίντεο και άλλα πολυμέσα. Όλα τα πολυμέσα αλλάζουν μέγεθος και μετατρέπονται. Εξαιρετικά μεγάλα αρχεία που δεν μπορούν να συμπιεστούν σε προεπισκόπηση δεν θα ενσωματωθούν ανεξάρτητα από αυτές τις ρυθμίσεις.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Όταν δημοσιεύονται ως σύνδεσμοι στη συνομιλία';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Όταν ανεβάζεται απευθείας στο $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle =>
      'Προεπισκοπήσεις συνδέσμων';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Ελέγξτε πώς προεπισκοπούνται οι σύνδεσμοι ιστοτόπων στη συνομιλία';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Εμφάνιση ενσωματώσεων και προεπισκόπησης συνδέσμων ιστοτόπων';

  @override
  String get messagesMediaReactionsSectionTitle => 'Αντιδράσεις';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Διαμόρφωση αντιδράσεων emoji στα μηνύματα';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Εμφάνιση αντιδράσεων emoji στα μηνύματα';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Περιεχόμενο spoiler';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Έλεγχος του τρόπου εμφάνισης του περιεχομένου spoiler';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Εμφάνιση περιεχομένου spoiler';

  @override
  String get messagesMediaSpoilersOnClickName => 'Με κλικ';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Εμφάνιση περιεχομένου spoiler όταν πατηθεί';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'Στα κανάλια που συντονίζω';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Εμφάνιση περιεχομένου spoiler πάντα στα κανάλια όπου έχετε την άδεια \"Διαχείριση μηνυμάτων\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Πάντα';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Να εμφανίζεται πάντα το περιεχόμενο spoiler';

  @override
  String get messagesMediaSizeSectionTitle => 'Προτιμήσεις μεγέθους πολυμέσων';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Προσαρμόστε το μέγιστο μέγεθος εμφάνισης για ενσωματωμένα και συνημμένα πολυμέσα. Μικρότερα μεγέθη χρησιμοποιούν λιγότερο χώρο στην οθόνη, ενώ μεγαλύτερα μεγέθη δείχνουν περισσότερη λεπτομέρεια.';

  @override
  String get messagesMediaSizeEmbedLabel =>
      'Πολυμέσα από συνδέσμους (ενσωματώσεις)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Μεταφορτωμένα συνημμένα';

  @override
  String get messagesMediaSizeCompactName => 'Συμπαγές (400x300)';

  @override
  String get messagesMediaSizeCompactDescription =>
      'Μικρότερο μέγεθος πολυμέσων';

  @override
  String get messagesMediaSizeComfortableName => 'Άνετο (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Μεγαλύτερο μέγεθος πολυμέσων με περισσότερη λεπτομέρεια';

  @override
  String get messagesMediaGifsSectionTitle => 'Συμπεριφορά GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Έλεγχος του τρόπου εισαγωγής GIF στο chat';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Αυτόματη αποστολή GIF όταν επιλεγεί';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Μεταφορτώσεις κάμερας';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Επιλέξτε αν οι φωτογραφίες και τα βίντεο που λαμβάνονται με την κάμερα της εφαρμογής θα διατηρούνται στη συσκευή σας';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Αποθήκευση στη συσκευή';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Αυτόματη συμπλήρωση εκφράσεων (αυτόματη συμπλήρωση με άνω και κάτω τελεία)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Ελέγξτε τι εμφανίζεται στην αυτόματη συμπλήρωση εκφράσεων όταν πληκτρολογείτε άνω και κάτω τελεία. Προσαρμόστε ποιες προτάσεις εμφανίζονται για να ταιριάζουν στις προτιμήσεις σας.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Εμφάνιση προεπιλεγμένων emoji στην αυτόματη συμπλήρωση εκφράσεων';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Εμφάνιση προσαρμοσμένων emoji στην αυτόματη συμπλήρωση εκφράσεων';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Εμφάνιση αυτοκόλλητων στην αυτόματη συμπλήρωση εκφράσεων';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Εμφάνιση αποθηκευμένων πολυμέσων στην αυτόματη συμπλήρωση εκφράσεων';

  @override
  String get accessibilitySaturationTitle => 'Κορεσμός';

  @override
  String get accessibilityVisualGroupTitle => 'Όραση';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Να υπογραμμίζονται πάντα οι σύνδεσμοι';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Εμφάνιση εναλλακτικού κειμένου στις εικόνες';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Εμφάνιση εναλλακτικού κειμένου κάτω από τις εικόνες, όταν είναι διαθέσιμο.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Αχνό διαγραμμένο κείμενο';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Προεπισκοπήσεις μηνυμάτων DM';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Λειτουργία προεπισκόπησης μηνυμάτων DM';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Όλα τα μηνύματα';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Εμφάνιση προεπισκοπήσεων μηνυμάτων για όλες τις συνομιλίες DM';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Μόνο μη αναγνωσμένα DM';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Να εμφανίζονται προεπισκοπήσεις μηνυμάτων μόνο για DM με μη αναγνωσμένα μηνύματα';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Καμία';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Να μην εμφανίζονται προεπισκοπήσεις μηνυμάτων στη λίστα DM';

  @override
  String get accessibilityScreenReaderGroupTitle =>
      'Πρόγραμμα ανάγνωσης οθόνης';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Έλεγχος του τρόπου λειτουργίας του $productName με προγράμματα ανάγνωσης οθόνης.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Ανακοίνωση νέων μηνυμάτων';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Τα προγράμματα ανάγνωσης οθόνης ανακοινώνουν τα νέα μηνύματα καθώς φτάνουν στο ανοιχτό κανάλι. Οι ήχοι ειδοποιήσεων δεν επηρεάζονται.';

  @override
  String get accessibilityTtsGroupTitle => 'Κείμενο σε ομιλία';

  @override
  String get accessibilityTtsGroupDescription =>
      'Επιλέξτε μια ταχύτητα για την εκφώνηση του κειμένου.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Ταχύτητα αναπαραγωγής ομιλίας';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Αναπαραγωγή δείγματος';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Σίγαση δείγματος';

  @override
  String get accessibilityPreviewButtonLabel => 'Κουμπί προεπισκόπησης';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Έτσι εμφανίζονται οι σύνδεσμοι: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Προεπισκόπηση χρήστη';

  @override
  String get accessibilityKeyboardGroupTitle => 'Πληκτρολόγιο';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Εμφάνιση περιγράμματος εστίασης στο πεδίο κειμένου συνομιλίας';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Το πλήκτρο Esc κάνει έξοδο από τη λειτουργία πληκτρολογίου';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Εμφάνιση συντομεύσεων μενού περιβάλλοντος';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Επιβεβαίωση πριν την έναρξη κλήσεων';

  @override
  String get accessibilityAnimationGroupTitle => 'Κίνηση';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Η μειωμένη κίνηση είναι ενεργή, επομένως οι κινούμενες εικόνες περιεχομένου είναι σε παύση από προεπιλογή. Μπορείτε να ενεργοποιήσετε οποιαδήποτε από αυτές ξανά για να συνεχίσει να παίζει.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Αναπαραγωγή κινούμενων emoji';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'Αυτόματη αναπαραγωγή GIF';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Αυτόματη αναπαραγωγή GIF όταν το $productName είναι στο προσκήνιο';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Αναπαραγωγή παρά τη μειωμένη κίνηση.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Σε παύση λόγω μειωμένης κίνησης. Ενεργοποιήστε για να συνεχίσουν να παίζουν τα κινούμενα emoji.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Σε παύση λόγω μειωμένης κίνησης. Ενεργοποιήστε το για να συνεχίσουν να παίζουν τα GIF.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Κινούμενα αυτοκόλλητα';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Προτίμηση κινούμενων αυτοκόλλητων';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Πάντα κινούμενη εικόνα';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Τα αυτοκόλλητα θα έχουν πάντα κινούμενη εικόνα';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Εφέ κίνησης στην αλληλεπίδραση';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Τα αυτοκόλλητα θα έχουν κινούμενη εικόνα όταν τα πατάτε';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Τα αυτοκόλλητα θα έχουν κινούμενη εικόνα όταν περνάτε το ποντίκι από πάνω τους ή αλληλεπιδράτε με αυτά';

  @override
  String get accessibilityStickerNeverAnimateName => 'Ποτέ κινούμενη εικόνα';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Τα αυτοκόλλητα δεν θα έχουν ποτέ κινούμενη εικόνα';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Πάντα σε κίνηση, παρά τη μειωμένη κίνηση.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Η μειωμένη κίνηση περιορίζει τα αυτοκόλλητα να κινούνται μόνο κατά την αλληλεπίδραση. Επιλέξτε «Πάντα κινούμενα» για παράκαμψη.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'Εκ προεπιλογής, οι κινούμενες εικόνες ενεργοποιούνται με την αλληλεπίδραση στο κινητό, για εξοικονόμηση μπαταρίας.';

  @override
  String get accessibilityMotionGroupTitle => 'Κίνηση';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Συγχρονισμός ρύθμισης μειωμένης κίνησης με το σύστημα';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Χρησιμοποιήστε την προτίμηση μειωμένης κίνησης του συστήματος αυτής της συσκευής ή προσαρμόστε την παρακάτω.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Μείωση κίνησης';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Απενεργοποίηση κινήσεων και μεταβάσεων. Ελέγχεται αυτήν τη στιγμή από τη ρύθμιση του συστήματός σας.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Απενεργοποίηση κινήσεων και μεταβάσεων σε όλη την εφαρμογή.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Τα κινούμενα emoji, τα GIF και τα αυτοκόλλητα παραμένουν υπό τον έλεγχό σας στην καρτέλα Κίνηση.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Έναρξη κλήσης;';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Είστε σίγουροι ότι θέλετε να ξεκινήσετε αυτήν την κλήση;';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Έναρξη κλήσης';

  @override
  String get accessibilityTtsSampleDescription =>
      'Ακούστε τη δοκιμαστική πρόταση στην επιλεγμένη ταχύτητα.';

  @override
  String get accessibilityTtsSampleText =>
      'Γιατρέ, έρχομαι από το μέλλον. Ήρθα εδώ με μια χρονομηχανή που εφηύρατε εσείς. Τώρα, χρειάζομαι τη βοήθειά σας για να επιστρέψω στο έτος 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Η σύνθεση ομιλίας δεν είναι διαθέσιμη σε αυτήν τη συσκευή.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Η αναπαραγωγή ομιλίας απέτυχε. Δοκιμάστε ξανά ή ελέγξτε αν λειτουργεί η έξοδος ήχου.';

  @override
  String get ttsSubstitutionUnknownUser => 'άγνωστος χρήστης';

  @override
  String get ttsSubstitutionUnknownRole => 'άγνωστος ρόλος';

  @override
  String get ttsSubstitutionUnknownChannel => 'άγνωστο κανάλι';

  @override
  String get ttsSubstitutionCodeBlock => 'μπλοκ κώδικα';

  @override
  String get ttsSubstitutionSpoiler => 'σπόιλερ';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'εμότζι $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'κάθετος $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName είπε: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Απαντώντας σε $replyAuthorName, $authorName είπε: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'έστειλε ένα αυτοκόλλητο';

  @override
  String get ttsSentAttachment => 'έστειλε ένα συνημμένο';

  @override
  String ttsSentAttachments(int count) {
    return 'απεστάλησαν $count συνημμένα';
  }

  @override
  String get ttsSentEmbed => 'έστειλε ένα ενσωματωμένο μήνυμα';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return 'Ο/Η $author έστειλε $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Έστειλε ένα συνημμένο';

  @override
  String systemPreviewPinnedMessage(String username) {
    return 'Ο/Η $username καρφίτσωσε ένα μήνυμα σε αυτό το κανάλι.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return 'Ο/Η $username πρόσθεσε τον/την $userName στην ομάδα.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return 'Ο/Η $username πρόσθεσε κάποιον στην ομάδα.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return 'Ο/Η $username αποχώρησε από την ομάδα.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return 'Ο/Η $username αφαίρεσε τον/την $userName από την ομάδα.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return 'Ο/Η $username αφαίρεσε κάποιον από την ομάδα.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return 'Ο/Η $username άλλαξε το όνομα του καναλιού σε $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return 'Ο/Η $username άλλαξε το όνομα του καναλιού.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return 'Ο/Η $username άλλαξε την εικόνα του καναλιού.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return 'Ο/Η $username ξεκίνησε μια κλήση.';
  }

  @override
  String get systemCallJoinTheCall => 'Συμμετοχή στην κλήση';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return 'Ο/Η $username ξεκίνησε μια κλήση που διήρκεσε $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Χάσατε μια κλήση από τον/την $username που διήρκεσε $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Χάσατε μια κλήση από τον/την $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'λίγα δευτερόλεπτα';

  @override
  String get systemCallDurationMinute => 'ένα λεπτό';

  @override
  String get systemCallDurationOneYear => '1 έτος';

  @override
  String get systemCallDurationOneMonth => '1 μήνας';

  @override
  String get systemCallDurationOneWeek => '1 εβδομάδα';

  @override
  String get systemCallDurationOneDay => '1 ημέρα';

  @override
  String get systemCallDurationOneHour => '1 ώρα';

  @override
  String systemCallDurationYears(int count) {
    return '$count χρόνια';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count μήνες';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count εβδομάδες';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count ημέρες';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count ώρες';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count λεπτά';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Ενημερώστε το $productName για να δείτε αυτό το μήνυμα.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Επιβεβαίωση σύνδεσης φωνής';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Είστε ήδη συνδεδεμένοι σε αυτό το φωνητικό κανάλι από $count άλλες συσκευές. Τι θέλετε να κάνετε;',
      one:
          'Είστε ήδη συνδεδεμένοι σε αυτό το φωνητικό κανάλι από $count άλλη συσκευή. Τι θέλετε να κάνετε;',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Μετάβαση σε αυτήν τη συσκευή';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Απλή σύνδεση (διατήρηση άλλων συνδέσεων)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Να μην κάνω τίποτα, δεν θέλω να μπω';

  @override
  String get voiceJoinFailedTitle => 'Αδυναμία συμμετοχής στη φωνητική κλήση';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Δεν ήταν δυνατή η αποσύνδεση των άλλων συσκευών σας. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get voiceChannelJoin => 'Συμμετοχή στο φωνητικό κανάλι';

  @override
  String get voiceCallJoin => 'Συμμετοχή στην κλήση';

  @override
  String get voiceChannelJoinConnect => 'Σύνδεση σε φωνητική συνομιλία';

  @override
  String get voiceChannelNoConnectPermission =>
      'Δεν έχετε δικαίωμα να μπείτε σε αυτό το φωνητικό κανάλι';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Το μικρόφωνο, η κάμερα και το περιεχόμενο κοινής χρήσης οθόνης είναι κρυπτογραφημένα από άκρο σε άκρο.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Το μικρόφωνο, η κάμερα και το περιεχόμενο κοινής χρήσης οθόνης είναι κρυπτογραφημένα από άκρο σε άκρο.';

  @override
  String get voiceChannelE2eeBroken =>
      'Η κρυπτογράφηση από άκρο σε άκρο δεν είναι διαθέσιμη επειδή υπάρχει μη υποστηριζόμενος συμμετέχων σε αυτό το φωνητικό κανάλι.';

  @override
  String get voiceCallE2eeBroken =>
      'Η κρυπτογράφηση από άκρο σε άκρο δεν είναι διαθέσιμη επειδή ένας μη υποστηριζόμενος συμμετέχων βρίσκεται σε αυτήν την κλήση.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Αυτός ο πελάτης πρέπει να ενημερωθεί πριν τη σύνδεση σε αυτήν την κρυπτογραφημένη κλήση.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Δεν ήταν δυνατή η εκκίνηση του μικροφώνου σας. Παραμένετε στην κλήση.';

  @override
  String get voiceChannelStatusConnecting => 'Σύνδεση…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Κινητό';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Συσκευή υπολογιστή';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'Σίγαση από την κοινότητα';

  @override
  String get voiceParticipantTooltipMuted => 'Σε σίγαση';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Κώφωση από την κοινότητα';

  @override
  String get voiceParticipantTooltipDeafened => 'Σε σίγαση ήχου';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Σύνδεση: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count συμμετέχοντες',
      one: '$count συμμετέχων',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Αποχώρηση';

  @override
  String get voiceControlMute => 'Σίγαση';

  @override
  String get voiceControlUnmute => 'Αποσίγαση';

  @override
  String get voiceControlDeafen => 'Σίγαση ήχου';

  @override
  String get voiceControlUndeafen => 'Κατάργηση σίγασης ήχου';

  @override
  String get voiceControlVideo => 'Βίντεο';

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
  String get voiceControlFlipCamera => 'Αλλαγή κάμερας';

  @override
  String get voiceControlScreenShare => 'Κοινή χρήση οθόνης';

  @override
  String get voiceScreenShareNotificationText =>
      'Γίνεται κοινή χρήση της οθόνης σας.';

  @override
  String get voiceControlDisconnect => 'Αποσύνδεση';

  @override
  String get voiceInChat => 'Σε φωνητική συνομιλία';

  @override
  String get voiceConnectionFailed => 'Η σύνδεση απέτυχε';

  @override
  String get voiceConnectionRetry => 'Δοκιμάστε ξανά';

  @override
  String get voiceConnectionDismiss => 'Παράβλεψη';

  @override
  String get voiceCallControlsSheetLabel => 'Χειριστήρια φωνητικής κλήσης';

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
  String get voiceConnectionDisconnected => 'Αποσυνδέθηκε';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: ${currentLatency}ms';
  }

  @override
  String get voiceMeasuringLatency => 'Μέτρηση καθυστέρησης...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Μετάβαση στο $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Αλλαγή μεγέθους πλαϊνής στήλης';

  @override
  String get voiceConnectionTitle => 'Σύνδεση φωνής';

  @override
  String get voiceConnectionAdvancedStats => 'Για προχωρημένους';

  @override
  String get voiceShowCallAvatars => 'Εμφάνιση avatar κλήσης';

  @override
  String get voiceShowConnectionId => 'Εμφάνιση αναγνωριστικού σύνδεσης';

  @override
  String get voiceAudioProcessing => 'Επεξεργασία ήχου';

  @override
  String get voiceConnectionSessionSection => 'Συνεδρία';

  @override
  String get voiceConnectionDurationLabel => 'Διάρκεια';

  @override
  String get voiceConnectionParticipantsLabel => 'Συμμετέχοντες';

  @override
  String get voiceConnectionNetworkSection => 'Δίκτυο';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Αστάθεια (Jitter)';

  @override
  String get voiceConnectionSendLabel => 'Αποστολή';

  @override
  String get voiceConnectionReceiveLabel => 'Λήψη';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutesλ $secondsδ';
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
  String get userAreaMuteMicrophone => 'Σίγαση μικροφώνου';

  @override
  String get userAreaUnmuteMicrophone => 'Ενεργοποίηση μικροφώνου';

  @override
  String get userAreaUserSettings => 'Ρυθμίσεις χρήστη';

  @override
  String get voiceParticipantMenuViewProfile => 'Προβολή προφίλ';

  @override
  String get voiceParticipantMenuReport => 'Αναφορά';

  @override
  String get voiceParticipantMenuFocus => 'Εστίαση σε αυτό το άτομο';

  @override
  String get voiceParticipantMenuUnfocus => 'Κατάργηση εστίασης';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Σίγαση μέλους στην κοινότητα';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Σίγαση ήχου μέλους στην κοινότητα';

  @override
  String get voiceParticipantMenuUserVolume => 'Ένταση χρήστη';

  @override
  String get voiceParticipantMenuStreamVolume => 'Ένταση ροής';

  @override
  String get voiceParticipantMenuStopStreaming => 'Διακοπή ροής';

  @override
  String get voiceControlChat => 'Συνομιλία';

  @override
  String get voiceCallViewModeLabel => 'Προβολή';

  @override
  String get voiceCallViewModeGrid => 'Πλέγμα';

  @override
  String get voiceCallViewModeFocus => 'Εστίαση';

  @override
  String get voicePanelSettingsSectionTitle => 'Ρυθμίσεις φωνής';

  @override
  String get voicePanelUseEarpieceLabel => 'Χρήση ακουστικού';

  @override
  String get voiceOutputRouteSpeaker => 'Ηχείο';

  @override
  String get voiceOutputRouteEarpiece => 'Ακουστικό';

  @override
  String get voiceOutputRouteHeadset => 'Ακουστικά';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hearing aid';

  @override
  String get voiceOutputRouteUsb => 'USB headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Αλλαγή εξόδου ήχου';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Εμφάνιση μόνο βίντεο';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Εμφάνιση μόνο των συμμετεχόντων που έχουν ενεργοποιήσει την κάμερά τους.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Εμφάνιση της κάμεράς μου';

  @override
  String get voicePrioritizeSpeakersLabel => 'Προτεραιότητα σε ομιλητές';

  @override
  String get voiceTextChatShow => 'Εμφάνιση συνομιλίας';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αναπάντητα μηνύματα',
      one: '$count αναπάντητο μήνυμα',
    );
    return 'Εμφάνιση συνομιλίας με $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Απαιτείται άδεια κάμερας για βίντεο.';

  @override
  String get voiceMicPermissionRequired =>
      'Επιτρέψτε την πρόσβαση στο μικρόφωνο για να καταργήσετε τη σίγαση σε αυτήν την κλήση.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Δεν ήταν δυνατή η εκκίνηση της κοινής χρήσης οθόνης. Προσπαθήστε ξανά.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Η άδεια κοινής χρήσης οθόνης απορρίφθηκε.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Η κοινή χρήση οθόνης δεν είναι διαθέσιμη σε αυτήν τη συσκευή.';

  @override
  String get voiceWatchStream => 'Παρακολούθηση ροής';

  @override
  String get voiceStopWatching => 'Διακοπή παρακολούθησης';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Παύση παρακολούθησης της τρέχουσας ροής';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Πλήρης οθόνη';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Έξοδος από πλήρη οθόνη';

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
    return 'Ζουμ $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Προβάλλετε';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Η ροή σας είναι ζωντανή για τους συμμετέχοντες.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Βίντεο από άτομο που έχετε μπλοκάρει';

  @override
  String get voiceLiveBadge => 'Ζωντανά';

  @override
  String get dmVoiceViewCall => 'Προβολή κλήσης';

  @override
  String get dmVoiceCallFullScreen => 'Πλήρης οθόνη';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Άνοιγμα κλήσης σε πλήρη οθόνη';

  @override
  String get dmVoiceStripStatusConnecting => 'Σύνδεση…';

  @override
  String get dmVoiceStripStatusInCall => 'Σε κλήση';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Φωνητική κλήση';

  @override
  String get dmVoiceCallBarConnecting => 'Σύνδεση…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Απευθείας κλήση';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Ομαδική κλήση';

  @override
  String get dmVoiceCallBarIssueFallback => 'Πρόβλημα φωνής';

  @override
  String get dmVoiceFullscreenTitle => 'Φωνή';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Φωνή συνδέθηκε';

  @override
  String get notificationsPageTitle => 'Ειδοποιήσεις';

  @override
  String get notificationsFilterUnreads => 'Μη αναγνωσμένα';

  @override
  String get notificationsFilterMentions => 'Αναφορές';

  @override
  String get notificationsBookmarksTooltip => 'Σελιδοδείκτες';

  @override
  String get notificationsMentionFilterTooltip => 'Φιλτράρισμα αναφορών';

  @override
  String get notificationsMentionFiltersTitle => 'Φίλτρα αναφορών';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Συμπερίληψη αναφορών @everyone και @here';

  @override
  String get notificationsMentionIncludeRoles => 'Συμπερίληψη αναφορών ρόλων';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Συμπερίληψη όλων των αναφορών κοινότητας';

  @override
  String get notificationsNoUnreadTitle =>
      'Δεν υπάρχουν μη αναγνωσμένα μηνύματα';

  @override
  String get notificationsNoUnreadBody => 'Τα είδατε όλα.';

  @override
  String get notificationsNoMentionsTitle => 'Καμία πρόσφατη αναφορά';

  @override
  String get notificationsNoMentionsBody =>
      'Όλες οι @αναφορές σας θα εμφανίζονται εδώ για 7 ημέρες.';

  @override
  String get notificationsMentionsEndTitle => 'Φτάσατε στο τέλος';

  @override
  String get notificationsMentionsEndBody =>
      'Έχετε δει όλες τις πρόσφατες αναφορές σας. Μην ανησυχείτε, σύντομα θα εμφανιστούν κι άλλες εδώ.';

  @override
  String get notificationsJump => 'Μετάβαση';

  @override
  String get notificationsRemoveMentionTooltip => 'Κατάργηση αναφοράς';

  @override
  String get notificationsViewAllUnread => 'Προβολή όλων των μη αναγνωσμένων';

  @override
  String get notificationsMarkAsRead => 'Σήμανση ως αναγνωσμένου';

  @override
  String get notificationsExpand => 'Ανάπτυξη';

  @override
  String get notificationsCollapse => 'Σύμπτυξη';

  @override
  String get notificationsMessageUnavailable => 'Αυτό το μήνυμα δεν φορτώθηκε.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return 'Ο/Η $author σας ανέφερε στο $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return 'Ο/Η $author σας απάντησε στο $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return 'Ο/Η $author σας ανέφερε:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return 'Ο/Η $author σας απάντησε:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Αποστολή απάντησης';

  @override
  String get notificationsRecentActivity => 'Πρόσφατη δραστηριότητα';

  @override
  String get notificationsRemoveNotification => 'Αφαίρεση ειδοποίησης';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining χαρακτήρες απομένουν';
  }

  @override
  String get characterCounterTooLong => 'Το μήνυμα είναι πολύ μεγάλο';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Τα μηνύματα μπορούν να έχουν έως $maxLengthString χαρακτήρες. Συντομεύστε αυτό το μήνυμα για να το στείλετε.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining χαρακτήρες απομένουν. Αποκτήστε το $productName για να γράψετε έως και $premiumMaxLength χαρακτήρες.';
  }

  @override
  String get chatMessageFailedToSend => 'Αποτυχία αποστολής μηνύματος';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Αποτυχία αποστολής μηνύματος. Πατήστε για επιλογές.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Το μήνυμά σας δεν μπόρεσε να παραδοθεί. Αυτό συμβαίνει συνήθως επειδή δεν μοιράζεστε κοινότητα με τον παραλήπτη ή ο παραλήπτης δέχεται απευθείας μηνύματα μόνο από φίλους. Μπορεί επίσης να χρειαστεί να προσαρμόσετε τις δικές σας ρυθμίσεις απορρήτου απευθείας μηνυμάτων στο $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Το μήνυμά σας δεν ήταν δυνατό να παραδοθεί. Πρέπει να διεκδικήσετε τον λογαριασμό σας για να στείλετε απευθείας μηνύματα.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Το μήνυμά σας δεν παραδόθηκε. Πρέπει να διεκδικήσετε τον λογαριασμό σας για να στείλετε μηνύματα.';

  @override
  String get chatSendFailureContentBlocked =>
      'Το μήνυμά σας δεν παραδόθηκε επειδή επισημάνθηκε από τα συστήματα ασφαλείας μας. Αν πιστεύετε ότι πρόκειται για λάθος, επικοινωνήστε με την υποστήριξη.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Το μήνυμά σας δεν παραδόθηκε επειδή επισημάνθηκε από τα συστήματα ασφαλείας μας. Αν πιστεύετε ότι πρόκειται για λάθος, επικοινωνήστε με τους διαχειριστές αυτής της παρουσίας.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Το μήνυμά σας δεν μπόρεσε να παραδοθεί επειδή περιέχει ώριμα emoji ή αυτοκόλλητα που δεν επιτρέπονται σε αυτό το πλαίσιο.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Μόνο εσείς μπορείτε να δείτε αυτό το μήνυμα.';

  @override
  String get chatClientSystemDismiss => 'Παράβλεψη';

  @override
  String get privacyDashboardCommunicationSection => 'Επικοινωνία';

  @override
  String get privacyDashboardProfilePrivacySection => 'Απόρρητο προφίλ';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Φίλοι και απευθείας μηνύματα';

  @override
  String get privacyDashboardActivitySharingSection =>
      'Κοινή χρήση δραστηριοτήτων';

  @override
  String get privacyDashboardSensitiveContentSection => 'Ευαίσθητο περιεχόμενο';

  @override
  String get privacyDashboardDataExportSection => 'Εξαγωγή δεδομένων';

  @override
  String get privacyDashboardDataDeletionSection => 'Διαγραφή δεδομένων';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Ποιος μπορεί να δει το πλήρες προφίλ σας';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Φίλοι και όλες οι κοινότητες';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Το πλήρες προφίλ σας είναι ορατό σε φίλους και σε οποιονδήποτε βρίσκεται στις κοινότητές σας';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Μόνο φίλοι και μικρές κοινότητες';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Το πλήρες προφίλ σας είναι ορατό σε φίλους και μέλη των κοινοτήτων σας με 200 ή λιγότερα μέλη';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Μόνο φίλοι';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Το πλήρες προφίλ σας είναι ορατό μόνο στους φίλους σας';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Αιτήματα φιλίας';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Όλοι';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'Φίλοι φίλων';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Μέλη κοινότητας';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Απευθείας μηνύματα';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Να επιτρέπονται τα απευθείας μηνύματα από μέλη της κοινότητας';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Να επιτρέπονται τα απευθείας μηνύματα από bot κοινοτήτων';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Εισερχόμενες κλήσεις';

  @override
  String get privacyDashboardAllowedCallers => 'Επιτρεπόμενοι καλούντες';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Αποκλεισμός όλων των εισερχόμενων κλήσεων';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Επιτρέψτε μόνο στους φίλους σας να σας καλούν (προτείνεται)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Να επιτρέπονται φίλοι και επιπλέον ομάδες που θα επιλέξετε';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Να δέχεσαι κλήσεις από οποιονδήποτε, ακόμη και από αγνώστους';

  @override
  String get privacyDashboardAdditionalGroups => 'Πρόσθετες Ομάδες';

  @override
  String get privacyDashboardRingBehavior => 'Συμπεριφορά κλήσης';

  @override
  String get privacyDashboardSilentCalls => 'Σιωπηλές κλήσεις από όλους';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Ποιος μπορεί να σας προσθέσει σε ομαδικές συνομιλίες';

  @override
  String get privacyDashboardAllowedInvites => 'Επιτρεπόμενες προσκλήσεις';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Κανείς να μην μπορεί να σε προσθέσει σε ομαδικές συνομιλίες χωρίς να ρωτήσει';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Επιτρέψτε μόνο στους φίλους να σας προσθέσουν χωρίς άδεια (προτείνεται)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Να επιτρέπεται σε φίλους και επιπλέον ομάδες να σας προσθέτουν';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Να επιτρέπεται σε οποιονδήποτε να σας προσθέτει σε ομαδικές συνομιλίες χωρίς να ρωτά';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Φωνητική δραστηριότητα στο «Ενεργός τώρα»';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Κοινοποίηση της φωνητικής σας δραστηριότητας με φίλους';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Κοινοποίηση της φωνητικής δραστηριότητας σε όλους τους φίλους;';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Να σταματήσει η κοινοποίηση της φωνητικής δραστηριότητας σε όλους τους φίλους;';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Πρόκειται να αρχίσετε να μοιράζεστε τη φωνητική σας δραστηριότητα με όλους τους φίλους σας, συμπεριλαμβανομένων και των μελλοντικών. Αυτό στέλνει μια ενημέρωση σε όλους και μπορεί να αλλάξει ξανά μόνο μετά από 24 ώρες.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Πρόκειται να σταματήσετε να μοιράζεστε τη φωνητική σας δραστηριότητα με όλους τους φίλους σας, συμπεριλαμβανομένων και των μελλοντικών. Αυτό στέλνει μια ενημέρωση σε όλους και μπορεί να αλλάξει ξανά μόνο μετά από 24 ώρες.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Ναι, κοινοποίηση σε όλους τους φίλους';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Ναι, διακοπή κοινοποίησης';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Διαθέσιμο ξανά σε $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Η κοινοποίηση φωνητικής δραστηριότητας ενημερώθηκε';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Δεν ήταν δυνατή η ενημέρωση της κοινοποίησης φωνητικής δραστηριότητας αυτή τη στιγμή';

  @override
  String get privacyDashboardDataExportDesc =>
      'Δημιουργήστε ένα αρχείο με δυνατότητα λήψης των δεδομένων του λογαριασμού σας, συμπεριλαμβανομένων των μηνυμάτων και των διευθύνσεων URL των συνημμένων. Οι περισσότεροι θέλουν τα πάντα, αλλά μπορείτε να περιορίσετε το εύρος παρακάτω.';

  @override
  String get privacyDashboardExportMyData => 'Εξαγωγή των δεδομένων μου';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Οριστική διαγραφή των μηνυμάτων που έχετε στείλει σε DM, ομαδικές συνομιλίες και κοινότητες. Η διαδικασία εκτελείται στο παρασκήνιο και θα λάβετε ένα DM όταν ολοκληρωθεί.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Διαγραφή των μηνυμάτων μου';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Να επιτρέπονται τα απευθείας μηνύματα από μέλη της κοινότητας;';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Να αποκλείονται τα απευθείας μηνύματα από μέλη της κοινότητας;';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Να επιτρέπεται στα bot να σου στέλνουν απευθείας μηνύματα;';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Να αποκλείονται τα απευθείας μηνύματα από bot;';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Θέλετε να επιτρέψετε και τα απευθείας μηνύματα από μέλη των υπαρχουσών κοινοτήτων σας;';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Θέλετε επίσης να αποκλείσετε τα απευθείας μηνύματα από μέλη των υπαρχουσών κοινοτήτων σας;';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Θέλετε να επιτρέψετε και στα bot από τις υπάρχουσες κοινότητές σας να σας στέλνουν απευθείας μηνύματα;';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Θέλετε να μπλοκάρετε και τα bots από τις υπάρχουσες κοινότητές σας;';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Μπορείς επίσης να αλλάξεις αυτήν τη ρύθμιση ανά κοινότητα, πατώντας παρατεταμένα το όνομα της κοινότητας και επιλέγοντας Ρυθμίσεις απορρήτου.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Να επιτραπεί για όλες τις κοινότητες';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Αποκλεισμός για όλες τις κοινότητες';

  @override
  String get privacyDashboardDmConfirmSkip => 'Παράλειψη αυτού του βήματος';

  @override
  String get privacyDashboardDataRequestGoBack => 'Πίσω';

  @override
  String get privacyDashboardDataRequestExportTitle =>
      'Εξαγωγή των δεδομένων μου';

  @override
  String get privacyDashboardDataRequestDeleteTitle =>
      'Διαγραφή των μηνυμάτων μου';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Θα το επεξεργαστούμε το συντομότερο δυνατό. Θα λάβετε ένα email όταν το αρχείο σας είναι έτοιμο.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Θα το επεξεργαστούμε το συντομότερο δυνατό. Θα λάβετε ένα DM από εμάς όταν ολοκληρωθεί.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Τι να συμπεριλάβετε';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Τα πάντα';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Εξαγωγή κάθε μηνύματος που έχετε στείλει, καθώς και όλων των ρυθμίσεων του λογαριασμού σας, των συμμετοχών και των μεταδεδομένων σας.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Προσαρμοσμένη επιλογή';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Επιλέξτε ποιους τύπους συνομιλιών, κοινότητες και χρονικό διάστημα θα συμπεριλάβετε στο αρχείο.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Επιλέξτε τι θα συμπεριλάβετε';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Επιλέξτε ποια είδη συνομιλιών θα καθαρίσετε.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Μόνο μέρη στα οποία δεν έχω πλέον πρόσβαση';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Να διαγραφούν μόνο μηνύματα από κοινότητες και ομαδικές συνομιλίες από τις οποίες έχετε αποχωρήσει ή έχετε αφαιρεθεί.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Ποιες συνομιλίες';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Επιλέξτε τα είδη συνομιλιών που θέλετε να συμπεριλάβετε.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Ανοιχτά DM';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'Κλειστά DM';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Ομαδικές συνομιλίες';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Κοινότητες';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Ποιες κοινότητες';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Φίλτρο κοινότητας';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Να συμπεριληφθούν όλα εκτός από τα επιλεγμένα';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Μόνο οι επιλεγμένες';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Δεν είστε σε καμία κοινότητα αυτήν τη στιγμή.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Εύρος χρόνου';

  @override
  String get privacyDashboardDataRequestDateMode => 'Εύρος χρόνου';

  @override
  String get privacyDashboardDataRequestAllTime => 'Όλο το διάστημα';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Προσαρμοσμένο εύρος';

  @override
  String get privacyDashboardDataRequestStartDate => 'Ημερομηνία έναρξης';

  @override
  String get privacyDashboardDataRequestEndDate => 'Ημερομηνία λήξης';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Αφήστε ένα από τα δύο πεδία κενό για να μείνει αυτό το άκρο του εύρους χωρίς όριο.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Επιλέξτε τουλάχιστον έναν τύπο συνομιλίας για συμπερίληψη.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Η ημερομηνία έναρξης πρέπει να είναι νωρίτερα από την ημερομηνία λήξης.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Επισκόπηση και επιβεβαίωση';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Θα δημιουργήσουμε ένα αρχείο με δυνατότητα λήψης που θα περιέχει όλα τα μηνύματα που έχετε στείλει και θα σας στείλουμε email όταν είναι έτοιμο. Ο σύνδεσμος λήψης σε αυτό το email λήγει μετά από 7 ημέρες.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Θα δημιουργήσουμε ένα αρχείο με δυνατότητα λήψης που να ταιριάζει με τα παρακάτω φίλτρα και θα σας στείλουμε email όταν είναι έτοιμο. Ο σύνδεσμος λήψης σε αυτό το email λήγει μετά από 7 ημέρες.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Οριστική διαγραφή των μηνυμάτων που ταιριάζουν με τα παρακάτω φίλτρα. Αυτή η ενέργεια δεν μπορεί να αναιρεθεί.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Δεν υπάρχει ανάκτηση μόλις ξεκινήσει αυτή η διαδικασία. Θα σας στείλουμε DM όταν ολοκληρωθεί.';

  @override
  String get privacyDashboardDataRequestRequestExport =>
      'Αίτημα εξαγωγής δεδομένων';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Διαγραφή μηνυμάτων';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Εύρος';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Συνομιλίες';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Κοινότητες';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Εύρος χρόνου';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Καμία';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Από $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Μέχρι $end';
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
      other: '$count κοινότητες',
      one: '$count κοινότητα',
    );
    return 'Όλες εκτός από $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count κοινότητες',
      one: '$count κοινότητα',
    );
    return 'Μόνο $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Ανοιχτά απευθείας μηνύματα';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Κλειστά απευθείας μηνύματα';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Απευθείας μηνύματα (ανοιχτά και κλειστά)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms =>
      'Ομαδικές συνομιλίες';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Κοινότητες';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ώρες',
      one: '$hours ώρα',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes λεπτά',
      one: '$minutes λεπτό',
    );
    return '$_temp0 και $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ώρες',
      one: '$hours ώρα',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes λεπτά',
      one: '$minutes λεπτό',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds δευτερόλεπτα',
      one: '$seconds δευτερόλεπτο',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Απέτυχε η φόρτωση των ρυθμίσεων απορρήτου';

  @override
  String get privacyDashboardRetry => 'Επανάληψη';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Απέτυχε η αποθήκευση των ρυθμίσεων για ευαίσθητο περιεχόμενο.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Απέτυχε η ολοκλήρωση του αιτήματος.';

  @override
  String get chatMessageDeleteFailed => 'Αποτυχία διαγραφής μηνύματος';

  @override
  String get chatMessageAddReaction => 'Προσθήκη αντίδρασης';

  @override
  String get chatMessageOtherReaction => 'Other reaction…';

  @override
  String get doubleTapReactionHint => 'Πατήστε δύο φορές ένα μήνυμα για να';

  @override
  String get doubleTapEditHint =>
      'Πατήστε δύο φορές το δικό σας μήνυμα για να το επεξεργαστείτε';

  @override
  String get doubleTapReactionEdit => 'Επεξεργασία';

  @override
  String get doubleTapReactionEditTitle => 'Επεξεργασία προεπιλογής';

  @override
  String get doubleTapReactionEditSubtitle => 'Επιλέξτε emoji διπλού πατήματος';

  @override
  String get messagesMediaGesturesSectionTitle => 'Χειρονομίες';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Ρυθμίστε το διπλό πάτημα και τη σάρωση στα μηνύματα.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Emoji αντίδρασης';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Χρησιμοποιείται όταν το διπλό πάτημα έχει οριστεί για προσθήκη αντίδρασης.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Ενέργεια διπλού πατήματος';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Προσθήκη αντίδρασης';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Προσθέτει το προεπιλεγμένο emoji διπλού πατήματος ως αντίδραση.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Επεξεργασία μηνύματος';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Ανοίγει την επεξεργασία στα μηνύματα που στείλατε. Τα άλλα μηνύματα δεν επηρεάζονται.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Τίποτα';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Το διπλό πάτημα είναι απενεργοποιημένο.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Σάρωση από δεξιά προς τα αριστερά';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Σάρωση για απάντηση';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Σύρετε ένα μήνυμα για να απαντήσετε και πατήστε παρατεταμένα για να επεξεργαστείτε τα δικά σας μηνύματα.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Εμφάνιση λεπτομερειών καναλιού';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Σύρετε ένα μήνυμα ή πατήστε την κεφαλίδα του καναλιού για να ανοίξετε τις λεπτομέρειες του καναλιού σε πλαϊνό πλαίσιο.';

  @override
  String get chatMessageEdit => 'Επεξεργασία μηνύματος';

  @override
  String get chatMessageReply => 'Απάντηση';

  @override
  String get notificationReplyPlaceholder => 'Μήνυμα';

  @override
  String get notificationReplyFailed =>
      'Δεν ήταν δυνατή η αποστολή της απάντησης';

  @override
  String get notificationMarkReadFailed => 'Couldn\'t mark as read';

  @override
  String get notificationChannelMessages => 'Μηνύματα';

  @override
  String get notificationChannelDirectMessages => 'Άμεσα μηνύματα';

  @override
  String get notificationChannelForumPosts => 'Νέες αναρτήσεις φόρουμ';

  @override
  String get notificationChannelMessagesSilent => 'Μηνύματα χωρίς ήχο';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Άμεσα μηνύματα χωρίς ήχο';

  @override
  String get notificationChannelDescription => 'Μηνύματα και ειδοποιήσεις';

  @override
  String get notificationNewMessageFallback => 'Νέο μήνυμα';

  @override
  String get notificationLocalUserName => 'Εγώ';

  @override
  String get notificationGroupDmTitle => 'Ομαδική συνομιλία';

  @override
  String get notificationUnknownSender => 'Άγνωστο';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Attachment: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get chatMessageForward => 'Προώθηση';

  @override
  String get forwardMessageTitle => 'Προώθηση μηνύματος';

  @override
  String get forwardSearchHint => 'Αναζήτηση καναλιών ή απευθείας μηνυμάτων';

  @override
  String get forwardDirectMessagesSection => 'Απευθείας μηνύματα';

  @override
  String get forwardCommentHint => 'Προσθήκη σχολίου (προαιρετικό)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Αποστολή ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Δεν βρέθηκαν κανάλια';

  @override
  String get forwardSuccessToast => 'Το μήνυμα προωθήθηκε';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Τα σχόλια δεν είναι διαθέσιμα επειδή ένα επιλεγμένο κανάλι έχει ενεργοποιημένη τη λειτουργία αργής αποστολής.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Αναμονή λήξης της αργής λειτουργίας σε ένα ή περισσότερα επιλεγμένα κανάλια.';

  @override
  String get slowmodeRateLimitedTitle => 'Ενεργή αργή λειτουργία';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Η αργή λειτουργία είναι ενεργοποιημένη — περιμένετε $duration πριν στείλετε άλλο μήνυμα.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Η απευθείας μεταφόρτωση είναι απενεργοποιημένη κατά τη λειτουργία αργής ταχύτητας.';

  @override
  String get shareMediaTitle => 'Κοινοποίηση σε';

  @override
  String get shareMediaMessageHint => 'Προσθήκη προαιρετικού μηνύματος…';

  @override
  String get shareMediaSendButton => 'Αποστολή';

  @override
  String get shareMediaSuccessToast => 'Μέσα κοινοποιήθηκαν';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Κοινοποιήθηκε σε $count προορισμούς';
  }

  @override
  String get shareMediaFailedToast => 'Αποτυχία κοινοποίησης πολυμέσων';

  @override
  String get forwardDestinationNoSendPermission =>
      'Δεν μπορείτε να στείλετε μηνύματα εδώ';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Δεν μπορείτε να ενσωματώσετε συνδέσμους εδώ';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Δεν μπορείτε να επισυνάψετε αρχεία εδώ';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Η αποστολή μηνυμάτων έχει απενεργοποιηθεί σε αυτήν την κοινότητα';

  @override
  String get forwardDestinationTimedOut =>
      'Έχετε σε αναστολή σε αυτήν την κοινότητα';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Λειτουργία αργής αποστολής - περιμένετε $remaining';
  }

  @override
  String get chatMessageCopyText => 'Αντιγραφή μηνύματος';

  @override
  String get chatMessageCopyEmbedText => 'Αντιγραφή κειμένου ενσωμάτωσης';

  @override
  String get chatMessageTranslate => 'Μετάφραση';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Μεταφράστηκε από $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Δείτε το πρωτότυπο';

  @override
  String get chatMessageSeeTranslation => 'Δείτε τη μετάφραση';

  @override
  String get chatMessageTranslating => 'Μεταφράζοντας…';

  @override
  String get chatMessageTranslateFailed =>
      'Δεν ήταν δυνατή η μετάφραση αυτού του μηνύματος.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Η μετάφραση δεν είναι διαθέσιμη σε αυτήν τη συσκευή.';

  @override
  String get chatMessageSpeak => 'Εκφώνηση μηνύματος';

  @override
  String get chatMessageStopSpeaking => 'Διακοπή ομιλίας';

  @override
  String get chatMessagePin => 'Καρφίτσωμα μηνύματος';

  @override
  String get chatMessageUnpin => 'Κατάργηση καρφιτσώματος μηνύματος';

  @override
  String get chatMessageUnpinIt => 'Ξεκαρφιτσώστε το';

  @override
  String get chatMessageBookmark => 'Σελιδοδείκτης μηνύματος';

  @override
  String get chatMessageRemoveBookmark => 'Κατάργηση σελιδοδείκτη';

  @override
  String get chatMessageMarkAsUnread => 'Σήμανση ως μη αναγνωσμένου';

  @override
  String get chatMessageCopyMessageLink => 'Αντιγραφή συνδέσμου μηνύματος';

  @override
  String get chatMessageOpenLink => 'Άνοιγμα συνδέσμου';

  @override
  String get chatMessageCopyLink => 'Αντιγραφή συνδέσμου';

  @override
  String get chatMessageCopyMessageId => 'Αντιγραφή αναγνωριστικού μηνύματος';

  @override
  String get chatMessageViewReactions => 'Προβολή αντιδράσεων';

  @override
  String get chatMessageRemoveAllReactions => 'Κατάργηση όλων των αντιδράσεων';

  @override
  String get chatMessageDebug => 'Εντοπισμός σφαλμάτων μηνύματος';

  @override
  String get messageAlertNote => 'Σημείωση';

  @override
  String get messageAlertTip => 'Συμβουλή';

  @override
  String get messageAlertImportant => 'Σημαντικό';

  @override
  String get messageAlertWarning => 'Προειδοποίηση';

  @override
  String get messageAlertCaution => 'Προσοχή';

  @override
  String get chatMessageDebugSheetTitle => 'Εντοπισμός σφαλμάτων μηνύματος';

  @override
  String get chatMessageDebugCopyJson => 'Αντιγραφή JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Το JSON του μηνύματος αντιγράφηκε στο πρόχειρο';

  @override
  String get chatReactionsSheetTitle => 'Αντιδράσεις';

  @override
  String get chatReactionsSheetEmpty =>
      'Κανείς δεν έχει αντιδράσει ακόμα με αυτό.';

  @override
  String get chatReactionAddFailed => 'Αποτυχία προσθήκης αντίδρασης';

  @override
  String get chatReactionRemoveFailed => 'Αποτυχία αφαίρεσης αντίδρασης';

  @override
  String get chatMessageReport => 'Αναφορά μηνύματος';

  @override
  String get reportFlowTitleMessage => 'Αναφορά μηνύματος';

  @override
  String get reportFlowTitleUserProfile => 'Αναφορά προφίλ';

  @override
  String get reportFlowTitleCommunity => 'Αναφορά κοινότητας';

  @override
  String get reportFlowSummaryTitle => 'Έλεγχος αναφοράς';

  @override
  String get reportFlowSummarySubtitle =>
      'Βεβαιωθείτε ότι όλα φαίνονται σωστά πριν την αποστολή.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Αναφέρετε μόνο ό,τι πιστεύετε ειλικρινά ότι παραβιάζει τους κανόνες. Η κατάχρηση των αναφορών αντίκειται στις $guidelines μας.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'οδηγίες κοινότητας';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Αναφέρετε μόνο ό,τι πιστεύετε ειλικρινά ότι παραβιάζει τους κανόνες και παρακαλούμε μην στέλνετε την ίδια αναφορά δύο φορές.';

  @override
  String get reportFlowSelectedMessage => 'Μήνυμα που αναφέρετε';

  @override
  String get reportFlowSelectedPerson => 'Άτομο που αναφέρετε';

  @override
  String get reportFlowSelectedCommunity => 'Κοινότητα που αναφέρετε';

  @override
  String get reportFlowReportCategory => 'Οι απαντήσεις σας';

  @override
  String get reportFlowSubmit => 'Αποστολή αναφοράς';

  @override
  String get reportFlowBack => 'Πίσω';

  @override
  String get reportFlowNext => 'Επόμενο';

  @override
  String get reportFlowDone => 'Τέλος';

  @override
  String get reportFlowThankYouTitle => 'Η αναφορά στάλθηκε';

  @override
  String get reportFlowThankYouNoReportTitle =>
      'Ευχαριστούμε που το επισημάνατε';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Η ομάδα ασφαλείας του $productName θα ελέγξει την αναφορά σας. Δεν θα αποκαλύψουμε ότι προήλθε από εσάς.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Οι διαχειριστές αυτής της παρουσίας θα ελέγξουν την αναφορά σας. Δεν θα αποκαλύψουμε ότι προήλθε από εσάς.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Σας ευχαριστούμε που μας ενημερώσατε. Αυτό από μόνο του δεν παραβιάζει τους κανόνες μας, οπότε δεν στείλαμε αναφορά. Αν στοχεύει κάποιον ή χρησιμοποιεί ύβρεις, κάντε ξανά αναφορά και επιλέξτε «Κακοποιητικό ή επιβλαβές περιεχόμενο».';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Σας ευχαριστούμε που μας ενημερώσατε. Αυτό από μόνο του δεν παραβιάζει τους κανόνες μας, οπότε δεν στείλαμε αναφορά.';

  @override
  String get reportFlowMoreYouCanDo => 'Οι επιλογές σας';

  @override
  String reportFlowBlockName(String name) {
    return 'Μπλοκάρισμα $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Αποκρύπτει τα μηνύματά τους και τους εμποδίζει να σας στέλνουν μηνύματα';

  @override
  String get reportFlowBlockButton => 'Μπλοκάρισμα';

  @override
  String get reportFlowBlockedButton => 'Μπλοκαρίστηκε';

  @override
  String get reportFlowUrgentBanner =>
      'Αν κάποιος κινδυνεύει άμεσα, επικοινωνήστε πρώτα με τις τοπικές υπηρεσίες έκτακτης ανάγκης.';

  @override
  String get reportFlowLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση της φόρμας αναφοράς.';

  @override
  String get reportFlowTryAgain => 'Δοκιμάστε ξανά';

  @override
  String get reportFlowOutdated =>
      'Η φόρμα αναφοράς άλλαξε. Παρακαλώ ξεκινήστε ξανά.';

  @override
  String get reportFlowAlreadyReported => 'Έχετε ήδη αναφέρει αυτό το μήνυμα.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Έχετε ήδη αναφέρει αυτό το προφίλ σήμερα.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Έχετε ήδη αναφέρει αυτήν την κοινότητα.';

  @override
  String get reportFlowRateLimited =>
      'Στέλνετε αναφορές πολύ γρήγορα. Δοκιμάστε ξανά αργότερα.';

  @override
  String get reportFlowSubmitFailed =>
      'Η αναφορά σας δεν στάλθηκε. Δοκιμάστε ξανά.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Διεκδικήστε τον λογαριασμό σας και επαληθεύστε το email σας για να στείλετε αναφορές.';

  @override
  String get chatMessageSuppressEmbeds => 'Απόκρυψη ενσωματώσεων';

  @override
  String get chatMessageUnsuppressEmbeds => 'Εμφάνιση ενσωματώσεων';

  @override
  String get chatMessageDelete => 'Διαγραφή μηνύματος';

  @override
  String get chatMessageDeleteConfirmTitle => 'Διαγραφή μηνύματος';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Είστε σίγουροι ότι θέλετε να διαγράψετε αυτό το μήνυμα;';

  @override
  String get chatMessageDeleteAttachment => 'Διαγραφή συνημμένου';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Είστε σίγουροι ότι θέλετε να διαγράψετε αυτό το συνημμένο;';

  @override
  String get chatMessageEditAttachmentAltText =>
      'Επεξεργασία εναλλακτικού κειμένου';

  @override
  String get chatMessageMore => 'Περισσότερα';

  @override
  String get chatEditingMessage => 'Επεξεργασία μηνύματος';

  @override
  String get chatReplyOriginalDeleted => 'Το αρχικό μήνυμα διαγράφηκε';

  @override
  String get chatReplyOriginalFailedToLoad => 'Το αρχικό μήνυμα δεν φορτώθηκε';

  @override
  String get chatReplyAttachedMedia => 'Το μήνυμα περιέχει συνημμένα πολυμέσα';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αποκλεισμένα μηνύματα',
      one: '$count αποκλεισμένο μήνυμα',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count πιθανά μηνύματα spammer',
      one: '$count πιθανό μήνυμα spammer',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Η απάντηση είναι κρυφή, επειδή ο αρχικός συντάκτης είναι μπλοκαρισμένος.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Η απάντηση είναι κρυφή, επειδή ο αρχικός συντάκτης έχει επισημανθεί ως αποστολέας spam.';

  @override
  String get devMarkAsSpamLocally => 'Σήμανση ως ανεπιθύμητου τοπικά';

  @override
  String get devIgnoreSpamFlag => 'Παράβλεψη επισήμανσης ανεπιθύμητου';

  @override
  String get chatMessagesLoadError => 'Δεν ήταν δυνατή η φόρτωση μηνυμάτων.';

  @override
  String get dmEmptyStateTitle => 'No messages yet';

  @override
  String get dmEmptyStateBody => 'Send a message to start the conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Τα μηνύματα δεν φορτώθηκαν';

  @override
  String get chatReplyMentionOverrideTitle => 'Παράκαμψη προτίμησης αναφοράς;';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return 'Ο/Η $authorNickname προτιμά να γίνεται αναφορά (@mention) στις απαντήσεις. Να σταλεί χωρίς την αναφορά παρόλα αυτά;';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return 'Ο/Η $authorNickname προτιμά οι απαντήσεις να μην περιέχουν αναφορά (@mention). Να σταλεί με την αναφορά παρόλα αυτά;';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Παράβλεψη προτίμησης';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Κάντε κλικ για να απενεργοποιήσετε την ειδοποίηση του χρήστη στον οποίο απαντάτε.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Κάντε κλικ για να ενεργοποιήσετε την ειδοποίηση του χρήστη στον οποίο απαντάτε.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Αναφορά χρήστη στον οποίο απαντάτε';

  @override
  String get chatReplyMentionOn => 'ΕΝΕΡΓΟ';

  @override
  String get chatReplyMentionOff => 'ΑΝΕΝΕΡΓΟ';

  @override
  String chatReplyingTo(String authorName) {
    return 'Απάντηση στον/στην $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Προωθήθηκε από $source';
  }

  @override
  String get chatForwardedLabel => 'Προωθήθηκε';

  @override
  String get chatForwardedFromLabel => 'Προωθήθηκε από';

  @override
  String get chatReplyCancel => 'Ακύρωση απάντησης';

  @override
  String get chatEditMessageHint => 'Επεξεργασία μηνύματος';

  @override
  String get chatEditNoChanges => 'Δεν υπάρχουν αλλαγές για αποθήκευση';

  @override
  String get chatEditFailed => 'Το μήνυμά σας δεν ενημερώθηκε';

  @override
  String get chatEditFailedEditAgain => 'Νέα επεξεργασία';

  @override
  String get chatChannelNotReady =>
      'Αυτό το κανάλι δεν είναι έτοιμο ακόμα. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get chatMessageEdited => '(επεξεργασμένο)';

  @override
  String get chatMessageSilent => 'Αυτό ήταν ένα μήνυμα @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Σήμερα στις $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Χθες στις $time';
  }

  @override
  String get mediaViewerImagePreview => 'Προεπισκόπηση εικόνας';

  @override
  String get mediaViewerClose => 'Κλείσιμο προβολής πολυμέσων';

  @override
  String get mediaViewerOpenInBrowser => 'Άνοιγμα στο πρόγραμμα περιήγησης';

  @override
  String get mediaViewerOptions => 'Επιλογές πολυμέσων';

  @override
  String get mediaViewerCopyLink => 'Αντιγραφή συνδέσμου';

  @override
  String get mediaViewerForward => 'Προώθηση';

  @override
  String get mediaViewerZoomIn => 'Μεγέθυνση';

  @override
  String get mediaViewerZoomOut => 'Σμίκρυνση';

  @override
  String get mediaViewerPreviousAttachment => 'Προηγούμενο συνημμένο';

  @override
  String get mediaViewerNextAttachment => 'Επόμενο συνημμένο';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Συνημμένο $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Παράβλεψη';

  @override
  String get videoPlayerPlay => 'Αναπαραγωγή';

  @override
  String get videoPlayerPause => 'Παύση';

  @override
  String get videoPlayerVolume => 'Ένταση';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Ταχύτητα αναπαραγωγής ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Πλήρης οθόνη';

  @override
  String get chatAttachmentVideoToggleControls => 'Εναλλαγή ελέγχων βίντεο';

  @override
  String get chatAttachmentVideoMute => 'Σίγαση βίντεο';

  @override
  String get chatAttachmentVideoUnmute => 'Αποσίγαση βίντεο';

  @override
  String get chatAttachmentVideoPlay => 'Αναπαραγωγή βίντεο';

  @override
  String get chatAttachmentVideoPause => 'Παύση βίντεο';

  @override
  String get chatAttachmentVideoProgress => 'Πρόοδος βίντεο';

  @override
  String get chatVideoPlaybackFailed =>
      'Δεν ήταν δυνατή η αναπαραγωγή αυτού του βίντεο.';

  @override
  String get chatImageCouldNotLoad =>
      'Δεν ήταν δυνατή η φόρτωση αυτής της εικόνας.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Ειδοποίηση χρηστών με αυτόν τον ρόλο που έχουν δικαίωμα προβολής αυτού του καναλιού.';

  @override
  String get composerAutocompleteSuggestions => 'Προτάσεις';

  @override
  String get composerAutocompleteCommandsHeading => 'Εντολές';

  @override
  String get composerAutocompleteChoicesHeading => 'Επιλογές';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Προαιρετικά ορίσματα';

  @override
  String get composerAutocompleteMediaHeading => 'Πολυμέσα';

  @override
  String get composerAutocompleteStickersHeading => 'Αυτοκόλλητα';

  @override
  String get composerAutocompleteEmojisHeading => 'Emoji';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'Δεν βρέθηκαν GIFs';

  @override
  String get composerCommandShrugDescription =>
      'Προσθέτει ¯\\_(ツ)_/¯ στο μήνυμά σου.';

  @override
  String get composerCommandTableflipDescription =>
      'Προσθέτει (╯°□°)╯︵ ┻━┻ στο μήνυμά σου.';

  @override
  String get composerCommandUnflipDescription =>
      'Προσθέτει ┬─┬ ノ( ゜-゜ノ) στο μήνυμά σου.';

  @override
  String get composerCommandMeDescription =>
      'Στείλτε ένα μήνυμα ενέργειας (εμφανίζεται με πλάγια γραφή).';

  @override
  String get composerCommandSpoilerDescription =>
      'Στείλτε μήνυμα spoiler (το τυλίγει σε ετικέτες spoiler).';

  @override
  String get composerCommandTtsDescription =>
      'Στείλτε ένα μήνυμα μετατροπής κειμένου σε ομιλία.';

  @override
  String get composerCommandNickDescription =>
      'Άλλαξε το ψευδώνυμό σου σε αυτήν την κοινότητα.';

  @override
  String get composerCommandKickDescription =>
      'Αποβολή μέλους από αυτήν την κοινότητα.';

  @override
  String get composerCommandBanDescription =>
      'Αποκλεισμός μέλους από αυτήν την κοινότητα.';

  @override
  String get composerCommandMsgDescription =>
      'Στείλτε ένα απευθείας μήνυμα σε έναν χρήστη.';

  @override
  String get composerCommandSavedDescription =>
      'Στείλτε ένα αποθηκευμένο πολυμεσικό στοιχείο.';

  @override
  String get composerCommandStickerDescription => 'Στείλτε ένα αυτοκόλλητο.';

  @override
  String get composerCommandGifDescription => 'Αναζήτηση και αποστολή GIF.';

  @override
  String get composerCommandMemberOption =>
      'Το μέλος στο οποίο θα εφαρμοστεί η ενέργεια.';

  @override
  String get composerCommandReasonOption => 'Λόγος (προαιρετικό).';

  @override
  String get composerCommandMessageOption => 'Το μήνυμα που θα σταλεί.';

  @override
  String get composerCommandQueryOption => 'Τι να αναζητήσετε.';

  @override
  String get composerCommandNicknameOption =>
      'Το νέο σου ψευδώνυμο, ή άφησέ το κενό για επαναφορά.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Πόσο από το πρόσφατο ιστορικό μηνυμάτων του μέλους θέλετε να διαγράψετε.';

  @override
  String get composerCommandDeleteMessagesNone => 'Να μην διαγραφεί τίποτα';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Προηγούμενες $count ημέρες';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Τελευταίες 24 ώρες';

  @override
  String get composerCommandOptionRequired =>
      'Αυτή η επιλογή είναι υποχρεωτική. Δώστε μια τιμή.';

  @override
  String get composerCommandClear => 'Εκκαθάριση εντολής';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Αλλάξατε το ψευδώνυμό σας σε αυτήν την κοινότητα από **$previousNickname** σε **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Άγνωστος χρήστης';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Απέτυχε η αποστολή μηνύματος στον/στην **$username**. Πιθανόν να έχει απενεργοποιήσει τα απευθείας μηνύματα ή να σε έχει μπλοκάρει.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count περισσότερα';
  }

  @override
  String get addGuildModalTitle => 'Προσθήκη κοινότητας';

  @override
  String get addGuildModalLandingDescription =>
      'Δημιουργία νέας κοινότητας ή συμμετοχή σε υπάρχουσα.';

  @override
  String get addGuildCreateCommunity => 'Δημιουργία κοινότητας';

  @override
  String get addGuildJoinCommunity => 'Συμμετοχή στην κοινότητα';

  @override
  String get addGuildImportDiscordTemplate => 'Εισαγωγή προτύπου Discord';

  @override
  String get addGuildJoinTitle => 'Γίνετε μέλος σε μια κοινότητα';

  @override
  String get addGuildJoinDescription =>
      'Εισάγετε τον σύνδεσμο πρόσκλησης για να μπείτε σε μια κοινότητα.';

  @override
  String get addGuildInviteLinkLabel => 'Σύνδεσμος πρόσκλησης';

  @override
  String get addGuildJoinSubmit => 'Συμμετοχή στην κοινότητα';

  @override
  String get addGuildInviteInvalid =>
      'Αυτή η πρόσκληση είναι άκυρη ή έχει λήξει.';

  @override
  String get addGuildCreateTitle => 'Δημιουργία κοινότητας';

  @override
  String get addGuildCreateDescription =>
      'Δημιουργήστε μια κοινότητα για να συνομιλείτε με τους φίλους σας.';

  @override
  String get addGuildCreateNameLabel => 'Όνομα κοινότητας';

  @override
  String get addGuildCreateSubmit => 'Δημιουργία κοινότητας';

  @override
  String get addGuildCreateFailed =>
      'Δεν ήταν δυνατή η δημιουργία της κοινότητας. Δοκιμάστε ξανά.';

  @override
  String get addGuildCreateClaimTitle => 'Διεκδικήστε τον λογαριασμό σας';

  @override
  String get addGuildCreateClaimDescription =>
      'Πρέπει να διεκδικήσετε τον λογαριασμό σας πριν δημιουργήσετε μια κοινότητα.';

  @override
  String get addGuildCreateVerifyTitle => 'Επαληθεύστε το email σας';

  @override
  String get addGuildCreateVerifyDescription =>
      'Πρέπει να επαληθεύσετε τη διεύθυνση email σας πριν δημιουργήσετε μια κοινότητα.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Τα κινούμενα εικονίδια δεν υποστηρίζονται κατά τη δημιουργία νέας κοινότητας. Χρησιμοποιήστε μια στατική εικόνα.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Δημιουργώντας μια κοινότητα, συμφωνείτε να ακολουθείτε και να τηρείτε τις ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Οδηγίες κοινότητας του $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Αυτό το instance είναι μια μοναδική κοινότητα, οπότε δεν μπορούν να δημιουργηθούν επιπλέον κοινότητες.';

  @override
  String get addGuildCreateChangeIcon => 'Αλλαγή εικονιδίου';

  @override
  String get addGuildCreateIconLabel => 'Εικονίδιο κοινότητας';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Μέγιστο 10MB. Προτεινόμενο: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Επικολλήστε μια διεύθυνση URL προτύπου Discord για να εισαγάγετε τη δομή του σε μια νέα κοινότητα.';

  @override
  String get addGuildImportUrlLabel => 'URL προτύπου';

  @override
  String get addGuildImportUrlInvalid =>
      'Εισαγάγετε έγκυρο σύνδεσμο ή κωδικό προτύπου Discord.';

  @override
  String get addGuildImportFetchFailed =>
      'Απέτυχε η λήψη του προτύπου κοινότητας. Το πρότυπο ενδέχεται να μην υπάρχει ή η εξωτερική υπηρεσία να μην είναι διαθέσιμη.';

  @override
  String get addGuildImportInvalidResponse =>
      'Αυτό δεν μοιάζει με έγκυρη απάντηση προτύπου.';

  @override
  String get addGuildImportTemplateLabel => 'Πρότυπο';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount κανάλια κειμένου, $voiceChannelCount κανάλια φωνής, $categoryCount κατηγορίες, $roleCount ρόλοι';
  }

  @override
  String get addGuildImportRemoveIcon => 'Αφαίρεση εικονιδίου';

  @override
  String get addGuildImportTemplateInvalid =>
      'Τα δεδομένα του προτύπου κοινότητας είναι άκυρα ή έχουν λανθασμένη μορφή.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Κατάργηση όλων των αντιδράσεων';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Είστε σίγουροι ότι θέλετε να αφαιρέσετε όλες τις αντιδράσεις από αυτό το μήνυμα;';

  @override
  String get chatMessagePinConfirm => 'Καρφίτσωμα';

  @override
  String get chatMessagePinConfirmDescription =>
      'Καρφιτσώστε αυτό το μήνυμα στο κανάλι για να το βλέπουν όλοι.';

  @override
  String get chatMessageUnpinConfirmTitle =>
      'Κατάργηση καρφιτσώματος μηνύματος';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Να στείλετε αυτό το καρφιτσωμένο μήνυμα πίσω στον χρόνο;';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username καρφίτσωσε $messageLink σε αυτό το κανάλι. Δείτε $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'ένα μήνυμα';

  @override
  String get systemPinMessageAllPinsLink => 'όλα τα καρφιτσωμένα μηνύματα';

  @override
  String get channelPinsEmptyTitle => 'Δεν υπάρχουν καρφιτσωμένα μηνύματα';

  @override
  String get channelPinsEmptyDescription =>
      'Τα καρφιτσωμένα μηνύματα εμφανίζονται εδώ.';

  @override
  String get channelDetailsFallbackTitle => 'Λεπτομέρειες';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Ομαδικό DM · $count μέλη';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Κλείνεις τη συνομιλία σου με τον/την $name;';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Έξοδος από την ομάδα $name;';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Ρυθμίσεις καναλιού';

  @override
  String get channelDetailsGroupSettingsTitle => 'Ρυθμίσεις ομάδας';

  @override
  String get channelDetailsDmSettingsTitle => 'Ρυθμίσεις DM';

  @override
  String get channelDetailsInvitePeople => 'Πρόσκληση ατόμων';

  @override
  String get channelDetailsCopyLink => 'Αντιγραφή συνδέσμου';

  @override
  String get channelMenuCopyChannelLink => 'Αντιγραφή συνδέσμου καναλιού';

  @override
  String get channelMenuCopyRedirectLink =>
      'Αντιγραφή συνδέσμου ανακατεύθυνσης';

  @override
  String get channelDetailsAddFriendsToGroup => 'Προσθήκη φίλων στην ομάδα';

  @override
  String get channelDetailsGroupInvites => 'Προσκλήσεις ομάδας';

  @override
  String get channelDetailsEditChannel => 'Επεξεργασία καναλιού';

  @override
  String get channelDetailsDeleteChannel => 'Διαγραφή καναλιού';

  @override
  String get channelSettingsEditCategory => 'Επεξεργασία κατηγορίας';

  @override
  String get channelSettingsTabOverview => 'Επισκόπηση';

  @override
  String get channelSettingsTabPermissions => 'Δικαιώματα';

  @override
  String get channelSettingsTabInvites => 'Προσκλήσεις';

  @override
  String get channelSettingsTabWebhooks => 'Webhook';

  @override
  String get channelSettingsDeleteChannel => 'Διαγραφή καναλιού';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Είστε σίγουροι ότι θέλετε να διαγράψετε το $channelName; Αυτή η ενέργεια δεν μπορεί να αναιρεθεί.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Είστε σίγουροι ότι θέλετε να διαγράψετε το $categoryName; Αυτή η ενέργεια δεν μπορεί να αναιρεθεί.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Διαγραφή κατηγορίας';

  @override
  String get channelSettingsChannelUpdated => 'Το κανάλι ενημερώθηκε';

  @override
  String get channelSettingsChannelName => 'Όνομα καναλιού';

  @override
  String get channelSettingsCategoryName => 'Όνομα κατηγορίας';

  @override
  String get channelSettingsMyCategory => 'Η κατηγορία μου';

  @override
  String get categoryExpandCategory => 'Ανάπτυξη κατηγορίας';

  @override
  String get categoryCollapseCategory => 'Σύμπτυξη κατηγορίας';

  @override
  String get categoryExpandAllCategories => 'Ανάπτυξη όλων των κατηγοριών';

  @override
  String get categoryCollapseAllCategories => 'Σύμπτυξη όλων των κατηγοριών';

  @override
  String get categoryMuteCategory => 'Σίγαση κατηγορίας';

  @override
  String get categoryUnmuteCategory => 'Κατάργηση σίγασης κατηγορίας';

  @override
  String get categoryCopyCategoryId => 'Αντιγραφή αναγνωριστικού κατηγορίας';

  @override
  String get categoryIdCopied => 'Αντιγράφηκε το αναγνωριστικό κατηγορίας';

  @override
  String get channelSettingsChannelNamePlaceholder => 'Γενικά';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Θέμα';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Πρόσθεσε ένα θέμα σε αυτό το κανάλι';

  @override
  String get channelSettingsInsertEmoji => 'Εισαγωγή emoji';

  @override
  String get channelSettingsTopicTooLongTitle =>
      'Το θέμα του καναλιού είναι πολύ μεγάλο.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Συντομεύστε το θέμα και δοκιμάστε ξανά.';

  @override
  String get channelSettingsSlowmode => 'Αργή λειτουργία';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Χρονικό διάστημα μεταξύ των μηνυμάτων. Η άδεια \"$bypassSlowmodePermissionLabel\" μπορεί να το παρακάμψει.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Ανενεργό';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds δευτερόλεπτα';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes λεπτά';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours ώρες';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute λεπτό';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour ώρα';
  }

  @override
  String get channelSettingsVoiceQuality => 'Ποιότητα φωνής';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Υψηλότερο bitrate = καλύτερη ποιότητα και υψηλότερη χρήση εύρους ζώνης.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Όριο συμμετεχόντων';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Μέγιστος αριθμός μελών που μπορούν να συμμετάσχουν ταυτόχρονα. Το 0 σημαίνει απεριόριστο.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count συμμετέχοντες',
      one: '$count συμμετέχων',
      zero: '∞ Κανένα όριο',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Όριο συνδέσεων';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Μέγιστος αριθμός ενεργών συνδέσεων που μπορεί να διατηρήσει ένα μέλος σε αυτό το κανάλι.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count συνδέσεις',
      one: '$count σύνδεση',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Περιοχή φωνής';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Επιλέξτε μια περιοχή φωνής για αυτό το κανάλι. Η Αυτόματη χρησιμοποιεί την πλησιέστερη περιοχή.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Αυτόματα';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση των περιοχών φωνής';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Δοκιμάστε ξανά σε λίγο.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Παράκαμψη της ρύθμισης επιπέδου $scopeLevel για αυτό το κανάλι. Το περιεχόμενο ακατάλληλο για ανηλίκους εμφανίζεται πίσω από μια πύλη πριν την είσοδο.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Κληρονομία';

  @override
  String get channelSettingsMatureContentOn => 'Ενεργό';

  @override
  String get channelSettingsMatureContentOff => 'Ανενεργό';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Σηματοδοτεί αυτό το κανάλι για περιεχόμενο ακατάλληλο για ανηλίκους.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Αφήστε αυτό το κανάλι χωρίς περιορισμούς για περιεχόμενο ακατάλληλο για ανηλίκους.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Κληρονομήθηκε από $inheritedSourceLabel: ενεργό';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Κληρονομήθηκε από $inheritedSourceLabel: απενεργοποιημένο';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Κατηγορία';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Κοινότητα';

  @override
  String get channelSettingsContentWarningToggle =>
      'Εμφάνιση προειδοποίησης περιεχομένου σε αυτό το κανάλι';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Ενεργοποιεί μια προτροπή συναίνεσης πριν την είσοδο σε αυτό το κανάλι.';

  @override
  String get channelSettingsContentWarningText =>
      'Προσαρμοσμένο κείμενο προειδοποίησης';

  @override
  String get channelSettingsContentWarningDefault =>
      'Περιέχει ευαίσθητο περιεχόμενο.';

  @override
  String get channelSettingsUnknownRole => 'Άγνωστος ρόλος';

  @override
  String get channelSettingsUnknownUser => 'Άγνωστος χρήστης';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Παρακάμψεις πρόσβασης';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Επεξεργασία πρόσβασης για $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Επιστροφή στις παρακάμψεις';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Διαμόρφωση βασικής πρόσβασης για αυτό το κανάλι';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Διαμόρφωση παρακάμψεων για αυτόν τον ρόλο';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Διαμόρφωση παρακάμψεων για αυτό το μέλος';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Αναζήτηση δικαιωμάτων…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Η πρόσβαση στο κανάλι ενημερώθηκε';

  @override
  String get channelSettingsPermissionsTitle => 'Έλεγχος πρόσβασης';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Αυτό το κανάλι συγχρονίζεται με τη γονική κατηγορία ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Αυτό το κανάλι δεν συγχρονίζεται με τη γονική κατηγορία ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Συγχρονισμός με την κατηγορία';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Το κανάλι συγχρονίστηκε με τη γονική κατηγορία';

  @override
  String get channelSettingsPermissionsAddOverride => 'Προσθήκη παράκαμψης';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Αναζήτηση ρόλων ή μελών…';

  @override
  String get channelSettingsDeleteInvite => 'Διαγραφή πρόσκλησης';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Να διαγραφεί αυτή η πρόσκληση; Δεν μπορεί να αναιρεθεί.';

  @override
  String get channelSettingsCopyInviteCode => 'Αντιγραφή κωδικού πρόσκλησης';

  @override
  String get channelSettingsCopyInviteUrl => 'Αντιγραφή URL πρόσκλησης';

  @override
  String get channelSettingsWebhookCreated => 'Το webhook δημιουργήθηκε';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Αποτυχία δημιουργίας webhook';

  @override
  String get channelSettingsCreateWebhook => 'Δημιουργία webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Διαχείριση συνδέσμων πρόσκλησης για αυτό το κανάλι.';

  @override
  String get channelSettingsInvitesCreate => 'Δημιουργία πρόσκλησης';

  @override
  String get channelSettingsInvitesEmpty => 'Δεν υπάρχουν σύνδεσμοι πρόσκλησης';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Αυτό το κανάλι δεν έχει συνδέσμους πρόσκλησης ακόμα. Δημιουργήστε έναν για να προσκαλέσετε άτομα σε αυτό το κανάλι.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Παρουσιάστηκε σφάλμα κατά τη φόρτωση των συνδέσμων πρόσκλησης για αυτό το κανάλι. Δοκιμάστε ξανά.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Διαχειριστείτε τα εισερχόμενα webhook που μπορούν να δημοσιεύουν μηνύματα σε αυτό το κανάλι.';

  @override
  String get channelSettingsWebhooksEmpty => 'Δεν υπάρχουν webhooks';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Δεν έχουν ρυθμιστεί webhooks για αυτό το κανάλι. Δημιουργήστε ένα webhook για να επιτρέψετε σε εξωτερικές εφαρμογές να δημοσιεύουν μηνύματα.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Αυτό το κανάλι δεν υποστηρίζει webhooks.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Χρειάζεστε την άδεια \"$permission\" για να προβάλετε και να επεξεργαστείτε τα webhooks για αυτό το κανάλι.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Αποτυχία φόρτωσης webhooks';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Παρουσιάστηκε σφάλμα κατά τη φόρτωση των webhooks για αυτό το κανάλι. Δοκιμάστε ξανά.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Δημιουργήθηκε από τον/την $creator στις $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Εικόνα προφίλ';

  @override
  String get channelSettingsWebhooksUploadImage => 'Ανέβασμα εικόνας';

  @override
  String get channelSettingsWebhooksRemove => 'Αφαίρεση';

  @override
  String get channelSettingsWebhooksName => 'Όνομα';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Όνομα webhook';

  @override
  String get channelSettingsWebhooksChannel => 'Κανάλι';

  @override
  String get channelSettingsWebhooksUrl => 'URL του webhook';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Αντιγραφή URL webhook';

  @override
  String get channelSettingsWebhooksDelete => 'Διαγραφή webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Δεν ήταν δυνατή η διαγραφή αυτού του webhook';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Διαγραφή αυτού του webhook; Δεν αναιρείται.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Δοκιμάστε ξανά σε λίγο.';

  @override
  String get channelMenuOpenChat => 'Άνοιγμα συνομιλίας';

  @override
  String get channelMenuDuplicateChannel => 'Αντιγραφή καναλιού';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Το νέο κανάλι θα χρησιμοποιεί τα δικαιώματα του $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Το νέο φωνητικό κανάλι θα χρησιμοποιεί τα δικαιώματα, το όριο χρηστών και τον ρυθμό bit του $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Μετακίνηση σε κατηγορία';

  @override
  String get channelMenuNoCategory => 'Χωρίς κατηγορία';

  @override
  String get channelMoveCategoryFullTitle => 'Η κατηγορία είναι πλήρης';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Αυτή η κατηγορία περιέχει ήδη τον μέγιστο αριθμό των $maxChannelsPerCategory καναλιών.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Επαναφορά κατάστασης συμφωνίας περιεχομένου ενηλίκων';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Να διαγραφούν τα μηνύματά σας σε αυτό το κανάλι;';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Αυτό θα διαγράψει οριστικά κάθε μήνυμα που έχετε στείλει ποτέ σε αυτό το κανάλι. Αυτή η ενέργεια δεν μπορεί να αναιρεθεί.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Διαγραφή των μηνυμάτων μου';

  @override
  String get channelMenuDeletedYourMessages => 'Διέγραψες τα μηνύματά σου';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Δεν ήταν δυνατή η διαγραφή των μηνυμάτων σας';

  @override
  String get channelDetailsSystemMessage => 'Μήνυμα συστήματος';

  @override
  String get channelDetailsTextChannel => 'Κανάλι κειμένου';

  @override
  String get channelDetailsVoiceChannel => 'Φωνητικό κανάλι';

  @override
  String get channelDetailsCategory => 'Κατηγορία';

  @override
  String get channelDetailsLinkChannel => 'Σύνδεση καναλιού';

  @override
  String get channelDetailsGenericChannel => 'Κανάλι';

  @override
  String get channelDetailsMutedConversation => 'Σίγαση συνομιλίας';

  @override
  String get channelDetailsUnmutedConversation =>
      'Η συνομιλία έχει γίνει ξανά ορατή';

  @override
  String get channelDetailsMutedChannel => 'Κανάλι σε σίγαση';

  @override
  String get channelDetailsUnmutedChannel => 'Κανάλι μη σε σίγαση';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Οι ρυθμίσεις ειδοποιήσεων ενημερώθηκαν';

  @override
  String get channelDetailsTabMembers => 'Μέλη';

  @override
  String get channelDetailsTabPins => 'Καρφιτσωμένα';

  @override
  String get channelDetailsActionMute => 'Σίγαση';

  @override
  String get channelDetailsActionUnmute => 'Κατάργηση σίγασης';

  @override
  String get channelDetailsActionSearch => 'Αναζήτηση';

  @override
  String get channelDetailsActionMore => 'Περισσότερα';

  @override
  String get channelDetailsMembersEmptyTitle =>
      'Δεν υπάρχουν μέλη για εμφάνιση';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Τα μέλη θα εμφανιστούν εδώ μόλις φορτώσουν τα δεδομένα της κοινότητας.';

  @override
  String get memberListPermissionDeniedTitle => 'Δεν μπορείτε να δείτε τα μέλη';

  @override
  String get memberListPermissionDeniedBody =>
      'Δεν μπορείτε να δείτε τα μέλη αυτού του καναλιού σε αυτήν την κοινότητα';

  @override
  String get memberListUnavailableTitle => 'Η λίστα μελών δεν είναι διαθέσιμη';

  @override
  String get memberListUnavailableBody =>
      'Οι λίστες μελών είναι προσωρινά μη διαθέσιμες σε αυτήν την κοινότητα';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Τα καρφιτσωμένα μηνύματα δεν φορτώθηκαν';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Τα μέλη με την άδεια \"Καρφίτσωμα μηνυμάτων\" μπορούν να καρφιτσώνουν μηνύματα για να τα βλέπουν όλοι.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Μπορείς να καρφιτσώσεις μηνύματα σε αυτή τη συνομιλία για να τα δουν όλοι.';

  @override
  String get channelDetailsPinsEndReached => 'Φτάσατε στο τέλος';

  @override
  String get channelHeaderPinnedMessages => 'Καρφιτσωμένα μηνύματα';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Καρφιτσωμένα μηνύματα, αδιάβαστα';

  @override
  String get channelHeaderMemberList => 'Λίστα μελών';

  @override
  String get channelHeaderInbox => 'Εισερχόμενα';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Ρυθμίσεις ειδοποιήσεων, σε σίγαση';

  @override
  String get channelHeaderOpenDetails => 'Άνοιγμα λεπτομερειών καναλιού';

  @override
  String get channelDetailsSearchTitle => 'Αναζήτηση';

  @override
  String get channelDetailsSearchHint => 'Αναζήτηση μηνυμάτων';

  @override
  String get channelDetailsSearchFilterFrom => 'Από';

  @override
  String get channelDetailsSearchFilterHas => 'Περιέχει';

  @override
  String get channelDetailsSearchFilterIn => 'Σε';

  @override
  String get channelDetailsSearchFilterMentions => 'Αναφορές';

  @override
  String get channelDetailsSearchFilterMore => 'Περισσότερα';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Ενεργό';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count κανάλια';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count χρήστες';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Χρήστης';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Φιλτράρισμα κατά κανάλι';

  @override
  String get channelDetailsSearchChannelsHint => 'Αναζήτηση καναλιών';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Δεν βρέθηκαν κανάλια';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Καρφιτσωμένα';

  @override
  String get channelDetailsSearchPinnedTrue => 'Μόνο καρφιτσωμένα';

  @override
  String get channelDetailsSearchPinnedFalse => 'Εξαίρεση καρφιτσωμένων';

  @override
  String get channelDetailsSearchClearFilter => 'Εκκαθάριση';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Τύπος συγγραφέα';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Ημερομηνία';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Ημερομηνία';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Επιλογή ημερομηνίας';

  @override
  String get channelDetailsSearchMoreFiltersLink =>
      'Σύνδεση ονόματος κεντρικού υπολογιστή';

  @override
  String get channelDetailsSearchMoreFiltersFileName =>
      'Το όνομα αρχείου περιέχει';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Επέκταση αρχείου';

  @override
  String get channelDetailsSearchContentPoll => 'Δημοσκόπηση';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Μηνύματα με δημοσκόπηση';

  @override
  String get channelDetailsSearchContentForward => 'Προώθηση';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Προωθούμενα μηνύματα';

  @override
  String get channelDetailsSearchFilterSort => 'Ταξινόμηση';

  @override
  String get channelHeaderSearchFiltersTitle => 'Φίλτρα αναζήτησης';

  @override
  String get channelHeaderSearchRecentTitle => 'Πρόσφατες αναζητήσεις';

  @override
  String get channelHeaderSearchUsersTitle => 'Χρήστες';

  @override
  String get channelHeaderSearchChannelsTitle => 'Κανάλια';

  @override
  String get channelHeaderSearchValuesTitle => 'Τιμές';

  @override
  String get channelHeaderSearchDatesTitle => 'Ημερομηνίες';

  @override
  String get channelHeaderSearchDefaultBadge => 'Προεπιλογή';

  @override
  String get channelHeaderSearchClearHistory => 'Εκκαθάριση';

  @override
  String get channelSearchRemoveRecent =>
      'Αφαίρεση από τις πρόσφατες αναζητήσεις';

  @override
  String get channelSearchFiltersButton => 'Φίλτρα';

  @override
  String get channelSearchFilterMenuTitle => 'Φιλτράρισμα αποτελεσμάτων';

  @override
  String get channelSearchFilterFromLabel => 'Από συγκεκριμένο άτομο';

  @override
  String get channelSearchFilterMentionsLabel => 'Αναφέρει συγκεκριμένο άτομο';

  @override
  String get channelSearchFilterHasLabel =>
      'Περιέχει σύνδεσμο, αρχείο ή ενσωμάτωση';

  @override
  String get channelSearchFilterInLabel => 'Σε συγκεκριμένο κανάλι';

  @override
  String get channelSearchFilterDuringLabel =>
      'Στάλθηκε σε συγκεκριμένη ημερομηνία';

  @override
  String get channelSearchFilterBeforeLabel => 'Στάλθηκε πριν από ημερομηνία';

  @override
  String get channelSearchFilterAfterLabel => 'Στάλθηκε μετά από ημερομηνία';

  @override
  String get channelSearchFilterPinnedLabel => 'Καρφιτσωμένο ή μη';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Κατά τύπο συντάκτη';

  @override
  String get channelSearchDateToday => 'Σήμερα';

  @override
  String get channelSearchDateYesterday => 'Χθες';

  @override
  String get channelSearchTabMessages => 'Μηνύματα';

  @override
  String get channelSearchTabImages => 'Εικόνες';

  @override
  String get channelSearchTabPins => 'Καρφιτσωμένα';

  @override
  String get channelSearchTabLinks => 'Σύνδεσμοι';

  @override
  String get channelSearchTabFiles => 'Αρχεία';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'ένας χρήστης';

  @override
  String get channelHeaderSearchFilterDescMentions => 'ένας χρήστης';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'σύνδεσμος, ενσωμάτωση, εικόνα, βίντεο, ήχος, αρχείο, αυτοκόλλητο, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'μια ημερομηνία ή εύρος ημερομηνιών';

  @override
  String get channelHeaderSearchFilterDescOn =>
      'μια ημερομηνία ή εύρος ημερομηνιών';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'μια ημερομηνία ή εύρος ημερομηνιών';

  @override
  String get channelHeaderSearchFilterDescAfter =>
      'μια ημερομηνία ή εύρος ημερομηνιών';

  @override
  String get channelHeaderSearchFilterDescIn => 'ένα κανάλι';

  @override
  String get channelHeaderSearchFilterDescPinned => 'σωστό ή λάθος';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'χρήστης, bot ή webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'ένα όνομα κεντρικού υπολογιστή, π.χ. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'μέρος ονόματος αρχείου συνημμένου';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'μια επέκταση αρχείου, π.χ. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'χρονική σήμανση ή συνάφεια';

  @override
  String get channelHeaderSearchFilterDescOrder => 'αύξουσα ή φθίνουσα';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString αποτελέσματα',
      one: '$countString αποτέλεσμα',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Φιλτράρισμα κατά χρήστη';

  @override
  String get channelDetailsSearchFilterByContent =>
      'Φιλτράρισμα κατά περιεχόμενο';

  @override
  String get channelDetailsSearchSortBy => 'Ταξινόμηση αποτελεσμάτων κατά';

  @override
  String get channelDetailsSearchIn => 'Αναζήτηση σε';

  @override
  String get channelDetailsSearchEmptyTitle =>
      'Αναζήτηση σε αυτήν τη συνομιλία';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Πληκτρολογήστε κείμενο, συγγραφέα ή φίλτρο περιεχομένου για να βρείτε μηνύματα.';

  @override
  String get channelDetailsSearchIndexingTitle =>
      'Οι συνομιλίες γίνονται ευρετηρίαση';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Δοκιμάστε ξανά σύντομα, μόλις ολοκληρωθεί η ευρετηρίαση της αναζήτησης σε αυτό το εύρος.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Κανένα αποτέλεσμα';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Δοκιμάστε διαφορετικούς όρους αναζήτησης ή φίλτρα.';

  @override
  String get channelDetailsMembersOnline => 'Σε σύνδεση';

  @override
  String get channelDetailsMembersOffline => 'Εκτός σύνδεσης';

  @override
  String get channelDetailsMemberYou => 'Εσείς';

  @override
  String get channelDetailsSearchUsersHint => 'Αναζήτηση χρηστών';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Πληκτρολογήστε για αναζήτηση μελών';

  @override
  String get channelDetailsSearchUsersEmpty => 'Δεν βρέθηκαν χρήστες';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Δεν υπάρχουν διαθέσιμοι χρήστες';

  @override
  String get channelDetailsDone => 'Τέλος';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Εμφάνιση μηνυμάτων που περιέχουν:';

  @override
  String get channelDetailsRetry => 'Επανάληψη';

  @override
  String get channelDetailsPinnedMessageTitle => 'Καρφιτσωμένο μήνυμα';

  @override
  String get channelDetailsSearchResultTitle => 'Αποτέλεσμα αναζήτησης';

  @override
  String get channelDetailsJumpToMessage => 'Μετάβαση στο μήνυμα';

  @override
  String get channelDetailsUnpinMessage => 'Κατάργηση καρφιτσώματος μηνύματος';

  @override
  String get channelDetailsCopyMessageLink => 'Αντιγραφή συνδέσμου μηνύματος';

  @override
  String get channelDetailsCopyMessageId =>
      'Αντιγραφή αναγνωριστικού μηνύματος';

  @override
  String get channelDetailsMessageUnpinned => 'Το μήνυμα αποκαρφιτσώθηκε';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Τρέχουσα κοινότητα';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Τρέχον DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Όλες οι κοινότητες';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Μόνο όλα τα DM';

  @override
  String get channelDetailsSearchScopeAllDms => 'Όλα τα DM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => 'Μόνο ανοιχτά DM';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Ανοιχτά DM';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Όλα τα DM + κοινότητες';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Ανοιχτά DM + κοινότητες';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Αναζήτηση μόνο στην τρέχουσα κοινότητα';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Αναζήτηση μόνο στο τρέχον DM';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Σε όλες τις Κοινότητες στις οποίες βρίσκεστε αυτήν τη στιγμή';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Μόνο σε όλα τα DM στα οποία έχετε βρεθεί ποτέ';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Σε όλα τα DM στα οποία έχετε βρεθεί ποτέ';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Σε όλα τα απευθείας μηνύματα που έχεις ανοιχτά μόνο';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Σε όλα τα άμεσα μηνύματα που έχεις ανοιχτά';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Σε όλα τα άμεσα μηνύματα που είχατε ποτέ + όλες τις Κοινότητες που βρίσκεστε τώρα';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Σε όλα τα άμεσα μηνύματα που έχεις ανοιχτά + σε όλες τις Κοινότητες που είσαι μέλος';

  @override
  String get channelDetailsSearchSortNewest => 'Πιο πρόσφατα πρώτα';

  @override
  String get channelDetailsSearchSortOldest => 'Παλαιότερα πρώτα';

  @override
  String get channelDetailsSearchSortRelevance => 'Πιο σχετικό';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Εμφάνιση πρώτα των πιο πρόσφατων μηνυμάτων';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Εμφάνιση πρώτα των παλαιότερων μηνυμάτων';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Εμφάνιση πρώτα των πιο σχετικών μηνυμάτων';

  @override
  String get channelDetailsSearchContentImage => 'Ανέβασμα εικόνας';

  @override
  String get channelDetailsSearchContentVideo => 'Μεταφόρτωση βίντεο';

  @override
  String get channelDetailsSearchContentAudio => 'Ανέβασμα ήχου';

  @override
  String get channelDetailsSearchContentFile => 'Μεταφόρτωση αρχείου';

  @override
  String get channelDetailsSearchContentLink => 'Σύνδεσμος';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Προεπισκόπηση συνδέσμου ή ενσωμάτωση';

  @override
  String get channelDetailsSearchContentSticker => 'Αυτοκόλλητο';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Μόνο ανεβασμένα αρχεία εικόνας';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Μόνο ανεβασμένα αρχεία βίντεο';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Μόνο ανεβασμένα αρχεία ήχου';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Οποιοδήποτε ανεβασμένο συνημμένο';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Πληκτρολογημένη διεύθυνση URL στο κείμενο μηνύματος';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Ανακτημένες προεπισκοπήσεις και εμπλουτισμένες ενσωματώσεις, όχι ανεβασμένα αρχεία';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Αυτοκόλλητο συνημμένο στο μήνυμα';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count τύποι';
  }

  @override
  String get personalNotesTitle => 'Προσωπικές σημειώσεις';

  @override
  String get personalNotesSubtitle =>
      'Ο προσωπικός σας χώρος για σκέψεις και υπενθυμίσεις';

  @override
  String groupDmWelcome(String displayName) {
    return 'Καλώς ήρθες στο $displayName. Πρόσθεσε φίλους για να ξεκινήσει η συζήτηση.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Επεξεργασία ομάδας';

  @override
  String get groupDmWelcomeAddFriends => 'Προσθήκη φίλων στην ομάδα';

  @override
  String get dmGroupInvites => 'Προσκλήσεις';

  @override
  String get groupDmEditTitle => 'Επεξεργασία ομάδας';

  @override
  String get groupDmGroupName => 'Όνομα ομάδας';

  @override
  String get groupDmMyGroup => 'Η ομάδα μου';

  @override
  String get groupDmGroupNameMaxLength =>
      'Το όνομα της ομάδας δεν πρέπει να υπερβαίνει τους 100 χαρακτήρες';

  @override
  String get groupDmGroupIcon => 'Εικονίδιο ομάδας';

  @override
  String get groupDmUploadIcon => 'Ανέβασμα εικονιδίου';

  @override
  String get groupDmChangeIcon => 'Αλλαγή εικονιδίου';

  @override
  String get groupDmRemoveIcon => 'Αφαίρεση εικονιδίου';

  @override
  String get groupDmUpdated => 'Η ομάδα ενημερώθηκε';

  @override
  String get groupDmUpdateFailed =>
      'Αδυναμία ενημέρωσης της ομάδας. Δοκιμάστε ξανά.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Τα κινούμενα εικονίδια δεν υποστηρίζονται. Χρησιμοποιήστε μια στατική εικόνα.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Τα κινούμενα εικονίδια δεν υποστηρίζονται';

  @override
  String get groupDmIconFileTooLargeTitle =>
      'Το αρχείο εικονιδίου είναι πολύ μεγάλο';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Το αρχείο εικονιδίου είναι πολύ μεγάλο. Επιλέξτε ένα αρχείο μικρότερο από $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat =>
      'Μη υποστηριζόμενη μορφή εικονιδίου';

  @override
  String get groupDmUnsupportedIconFormatBody =>
      'Μη υποστηριζόμενος τύπος αρχείου.';

  @override
  String get groupDmInvalidImage => 'Μη έγκυρη εικόνα';

  @override
  String get groupDmInvalidImageBody =>
      'Αυτή η εικόνα δεν είναι έγκυρη. Δοκιμάστε μια άλλη.';

  @override
  String get groupDmAddFriends => 'Προσθήκη';

  @override
  String get groupDmOrSendInvite => 'ή στείλτε μια πρόσκληση σε έναν φίλο:';

  @override
  String get groupDmGenerateInviteLink => 'Δημιουργία συνδέσμου πρόσκλησης';

  @override
  String get groupDmCreateInvite => 'Δημιουργία';

  @override
  String get groupDmInviteExpires24Hours => 'Η πρόσκλησή σας λήγει σε 24 ώρες';

  @override
  String get groupDmAddFriendFailed =>
      'Δεν ήταν δυνατή η προσθήκη αυτού του φίλου στην ομάδα. Δοκιμάστε ξανά.';

  @override
  String get groupDmGroupFull =>
      'Αυτή η ομάδα είναι πλήρης. Αφαιρέστε κάποιον πριν προσθέσετε κι άλλα άτομα.';

  @override
  String get groupDmRateLimited =>
      'Προχωράτε πολύ γρήγορα. Περιμένετε λίγο και δοκιμάστε ξανά.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Δεν ήταν δυνατή η δημιουργία συνδέσμου πρόσκλησης. Δοκιμάστε ξανά.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Δεν ήταν δυνατή η δημιουργία συνδέσμου πρόσκλησης. Δοκιμάστε ξανά.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Δεν έχετε άδεια να δημιουργήσετε πρόσκληση σε αυτό το κανάλι.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Αυτό το community έχει φτάσει στο όριο προσκλήσεων.';

  @override
  String get groupDmCopyInviteFailed =>
      'Αποτυχία αντιγραφής συνδέσμου πρόσκλησης';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Μόνο ο κάτοχος της ομάδας μπορεί να διαχειριστεί τις προσκλήσεις.';

  @override
  String get groupDmNoInvitesCreated => 'Δεν έχουν δημιουργηθεί προσκλήσεις';

  @override
  String get groupDmLoadingInvites => 'Φόρτωση προσκλήσεων...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Αποτυχία φόρτωσης προσκλήσεων. Δοκιμάστε ξανά.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Να ανακαλέσετε αυτήν την πρόσκληση; Δεν μπορεί να αναιρεθεί.';

  @override
  String get groupDmInviteRevoked => 'Η πρόσκληση ανακλήθηκε';

  @override
  String get groupDmRemoveFromGroup => 'Αφαίρεση από την ομάδα';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Να αφαιρεθεί ο/η $userName από την ομάδα;';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Αφαίρεση';

  @override
  String get groupDmRemovedFromGroup => 'Αφαιρέθηκε από την ομάδα';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return 'Ο/Η $userName είναι ακόμα στην ομάδα. Δοκιμάστε ξανά σε λίγο.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Δημιουργήθηκε από τον/την $name. Λήγει σε $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Αυτή είναι η αρχή του $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Στείλτε μήνυμα στον εαυτό σας';

  @override
  String channelComposerHint(String channelName) {
    return 'Μήνυμα προς #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Μήνυμα προς @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Μήνυμα προς $groupName';
  }

  @override
  String get groupDmComposerHint => 'Ομάδα μηνυμάτων';

  @override
  String get composerHint => 'Μήνυμα';

  @override
  String get composerOpenExpressionPicker => 'Άνοιγμα επιλογέα εκφράσεων';

  @override
  String get composerShowKeyboard => 'Εμφάνιση πληκτρολογίου';

  @override
  String get composerCloseAttachmentPanel => 'Κλείσιμο συλλογής συνημμένων';

  @override
  String get composerSendMessage => 'Αποστολή μηνύματος';

  @override
  String get chatAttachmentPanelPhotos => 'Φωτογραφίες';

  @override
  String get chatAttachmentPanelFiles => 'Αρχεία';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Χρειάζεται πρόσβαση στη βιβλιοθήκη φωτογραφιών';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Να επιτρέψετε πρόσβαση στη βιβλιοθήκη φωτογραφιών για να περιηγηθείτε και να επισυνάψετε πρόσφατες φωτογραφίες και βίντεο.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Άνοιγμα ρυθμίσεων';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Εδώ εμφανίζονται μόνο οι φωτογραφίες και τα βίντεο που επιλέξατε να μοιραστείτε.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Διαχείριση';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', αποστέλλεται';

  @override
  String get messageAccessibilityFailedSuffix => ', αποτυχία αποστολής';

  @override
  String get messageAccessibilityAttachmentSummary => 'ένα συνημμένο';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count συνημμένα';
  }

  @override
  String get messageAccessibilityImageSummary => 'μια εικόνα';

  @override
  String get messageAccessibilityVideoSummary => 'ένα βίντεο';

  @override
  String get messageAccessibilityAudioSummary => 'ένα αρχείο ήχου';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'αυτοκόλλητο $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'αρχείο $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'συνημμένο με απόκρυψη';

  @override
  String get messageAccessibilityEmbedSummary => 'ένα ενσωματωμένο';

  @override
  String get messageAccessibilityEmptySummary => 'ένα μήνυμα';

  @override
  String get personalNotesPrivateSpace => 'Ο προσωπικός σας χώρος';

  @override
  String get purgePersonalNotes => 'Εκκαθάριση προσωπικών σημειώσεων';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Αυτό θα διαγράψει οριστικά κάθε μήνυμα και συνημμένο στις προσωπικές σας σημειώσεις. Αυτό δεν μπορεί να αναιρεθεί.';

  @override
  String get purgePersonalNotesConfirmButton => 'Εκκαθάριση';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Εκκαθαρίστηκαν $count μηνύματα από τις προσωπικές σημειώσεις';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Οι προσωπικές σημειώσεις ήταν ήδη κενές';

  @override
  String get purgePersonalNotesFailed =>
      'Δεν ήταν δυνατή η εκκαθάριση των προσωπικών σημειώσεων';

  @override
  String get userSettingsGroupYourAccount => 'Ο λογαριασμός σας';

  @override
  String get userSettingsGroupBilling => 'Χρέωση';

  @override
  String get userSettingsGroupApplication => 'Εφαρμογή';

  @override
  String get userSettingsGroupDeveloper => 'Προγραμματιστής';

  @override
  String get userSettingsGroupStaffOnly => 'Μόνο για το προσωπικό';

  @override
  String get userSettingsSearchPlaceholder => 'Αναζήτηση ρυθμίσεων...';

  @override
  String get userSettingsSearchClear => 'Εκκαθάριση αναζήτησης';

  @override
  String get userSettingsSearchNoResults => 'Δεν βρέθηκαν ρυθμίσεις';

  @override
  String get userSettingsCopyLinkToSection =>
      'Αντιγραφή συνδέσμου προς την ενότητα';

  @override
  String get userSettingsCopyLinkToPage => 'Αντιγραφή συνδέσμου προς τη σελίδα';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Σελίδα $productName';
  }

  @override
  String get userSettingsNavProfile => 'Προφίλ';

  @override
  String get userSettingsNavSecurityLogin => 'Ασφάλεια & Σύνδεση';

  @override
  String get userSettingsNavFluxerPlutonium => 'Fluxer Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Δώρα';

  @override
  String get giftSettingsClaimAccountTitle => 'Διεκδικήστε τον λογαριασμό σας';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Διεκδικήστε τον λογαριασμό σας για να εξαργυρώσετε ή να διαχειριστείτε κωδικούς δώρου Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Εξαργύρωση δώρου';

  @override
  String get giftSettingsRedeemDescription =>
      'Εισαγάγετε έναν κωδικό δώρου για να εξαργυρώσετε Plutonium για τον λογαριασμό σας.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Εισαγωγή κωδικού δώρου…';

  @override
  String get giftSettingsRedeemButton => 'Εξαργύρωση';

  @override
  String get giftSettingsRedeemSuccess =>
      'Το δώρο εξαργυρώθηκε με επιτυχία. Απόλαυσε το Plutonium σου.';

  @override
  String get giftSettingsPurchasedTitle => 'Αγορασμένα δώρα';

  @override
  String get giftSettingsPurchasedDescription =>
      'Διαχειριστείτε τους κωδικούς δώρου Plutonium που αγοράσατε. Μοιραστείτε το URL του δώρου με κάποιον ξεχωριστό ή εξαργυρώστε το για τον εαυτό σας!';

  @override
  String get giftSettingsEmptyTitle => 'Δεν υπάρχουν δώρα ακόμα';

  @override
  String get giftSettingsEmptyDescription =>
      'Αγόρασε ένα δώρο Plutonium από την καρτέλα Plutonium για να μοιραστείς με φίλους.';

  @override
  String get giftSettingsGoToPlutonium => 'Μετάβαση στο Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Αποτυχία φόρτωσης αποθέματος δώρων';

  @override
  String get giftSettingsLoadFailedDescription => 'Δοκιμάστε ξανά αργότερα.';

  @override
  String get giftSettingsTryAgain => 'Δοκιμάστε ξανά';

  @override
  String get giftSettingsGiftUrl => 'URL δώρου';

  @override
  String get giftSettingsCopy => 'Αντιγραφή';

  @override
  String get giftSettingsCopied => 'Αντιγράφηκε';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Αγοράστηκε $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Εξαργυρώθηκε $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Εξαργυρώθηκε από τον/την $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Αυτό το δώρο έχει εξαργυρωθεί';

  @override
  String get giftSettingsRedeemForYourself => 'Εξαργύρωση για εσάς';

  @override
  String get giftSettingsShareWithFriend => 'Κοινοποίηση σε φίλο';

  @override
  String get premiumPlutoniumTagline =>
      'Ξεκλειδώστε υψηλότερα όρια και αποκλειστικές λειτουργίες, υποστηρίζοντας ταυτόχρονα μια ανεξάρτητη πλατφόρμα επικοινωνίας.';

  @override
  String get premiumPurchaseMode => 'Τρόπος αγοράς';

  @override
  String get premiumForMe => 'Για μένα';

  @override
  String get premiumAsAGift => 'Ως δώρο';

  @override
  String get premiumMonthly => 'Μηνιαία';

  @override
  String get premiumYearly => 'Ετήσιο';

  @override
  String get premiumPerMonth => 'ανά μήνα';

  @override
  String get premiumPerYear => 'ανά έτος';

  @override
  String get premiumOneTimePurchase => 'εφάπαξ αγορά';

  @override
  String get premiumSave17 => 'Εξοικονομήστε 17%';

  @override
  String get premiumUpgradeNow => 'Αναβάθμιση τώρα';

  @override
  String get premiumBuyGift => 'Αγορά δώρου';

  @override
  String get premiumOneYearGift => 'Δώρο 1 έτους';

  @override
  String get premiumOneMonthGift => 'Δώρο 1 μήνα';

  @override
  String get premiumScrollPrompt =>
      'Κάνε κύλιση προς τα κάτω για να δεις όλα τα προνόμια που περιλαμβάνονται με το Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Δωρεάν έναντι Plutonium';

  @override
  String get premiumFreeColumn => 'Δωρεάν';

  @override
  String get premiumGiftSectionTitle => 'Δώσε Plutonium';

  @override
  String get premiumGiftSectionDescription =>
      'Μοιράσου την εμπειρία Plutonium με τους φίλους σου αγοράζοντας μια συνδρομή δώρου.';

  @override
  String get premiumGiftBannerOne =>
      'Έχεις έναν νέο κωδικό δώρου που σε περιμένει!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Έχεις $count νέους κωδικούς δώρου να σε περιμένουν!';
  }

  @override
  String get premiumViewGifts => 'Προβολή δώρων';

  @override
  String get premiumReadyToUpgrade => 'Έτοιμοι για αναβάθμιση;';

  @override
  String get premiumReadyToBuyGift => 'Έτοιμοι να αγοράσετε ένα δώρο;';

  @override
  String get premiumManageSubscription => 'Διαχείριση συνδρομής';

  @override
  String get premiumRedeemGiftCode => 'Εξαργύρωση κωδικού δώρου';

  @override
  String get premiumGiftBadge => 'Δώρο';

  @override
  String get premiumCancelSubscriptionTitle => 'Ακύρωση συνδρομής;';

  @override
  String get premiumCancelSubscriptionBody =>
      'Διατηρείτε τα προνόμιά σας μέχρι την επόμενη ημερομηνία ανανέωσης και, στη συνέχεια, έχετε μια περίοδο χάριτος 3 ημερών για να εγγραφείτε ξανά και να διατηρήσετε το ιστορικό συνδρομών σας.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Ακύρωση συνδρομής';

  @override
  String get premiumPurchaseHistoryTitle => 'Ιστορικό αγορών';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Τα πρόσφατα τιμολόγιά σας. Για να αλλάξετε τον τρόπο πληρωμής για τη συνδρομή σας, προσθέστε ή επιλέξτε έναν στην πύλη χρεώσεων και ορίστε τον ως προεπιλογή.';

  @override
  String get premiumManagePaymentMethods => 'Διαχείριση τρόπων πληρωμής';

  @override
  String get premiumSelfServeRefundButton =>
      'Επιστροφή χρημάτων τελευταίας αγοράς';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Με την αγορά, αποδέχεστε τους <terms>Όρους παροχής υπηρεσιών</terms> και την <privacy>Πολιτική απορρήτου</privacy>.',
      'terms':
          'Με την αγορά, αποδέχεστε τους <terms>Όρους παροχής υπηρεσιών</terms>.',
      'other':
          'Με την αγορά, αποδέχεστε την <privacy>Πολιτική απορρήτου</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Με την αγορά, αποδεχτήκατε τους <terms>Όρους παροχής υπηρεσιών</terms> και την <privacy>Πολιτική απορρήτου</privacy>.',
      'terms':
          'Με την αγορά, αποδεχτήκατε τους <terms>Όρους παροχής υπηρεσιών</terms>.',
      'other':
          'Με την αγορά, αποδεχτήκατε την <privacy>Πολιτική απορρήτου</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Όροι παροχής υπηρεσιών</terms> και <privacy>Πολιτική απορρήτου</privacy>',
      'terms': '<terms>Όροι παροχής υπηρεσιών</terms>',
      'other': '<privacy>Πολιτική απορρήτου</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Ενεργό έως $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Ακυρώνεται';

  @override
  String premiumCancelsOn(String date) {
    return 'Ακυρώνεται στις $date. Τα προνόμια παραμένουν ενεργά μέχρι τότε.';
  }

  @override
  String get premiumReactivateSubscription => 'Ενεργοποίηση ξανά';

  @override
  String premiumGiftedUntil(String date) {
    return 'Δωρεάν μέχρι $date. Δεν ανανεώνεται αυτόματα.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Ο χρόνος δώρου σου έληξε. Εγγράψου για να συνεχίσεις με το Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Θα χρεωθείτε τώρα. Ο υπόλοιπος χρόνος δώρου σας προστίθεται μετά την περίοδο πληρωμής, ώστε να μην χαθεί τίποτα.';

  @override
  String get premiumComparisonFeatureColumn => 'Λειτουργία';

  @override
  String get premiumDisclaimerRefund =>
      'Οι επιστροφές χρημάτων με αυτοεξυπηρέτηση είναι διαθέσιμες εντός 3 ημερών από την πληρωμή, μία φορά κάθε 30 ημέρες. Η επιστροφή χρημάτων μιας συνδρομής την ακυρώνει. Οι αγοραστές από ΕΕ/ΕΟΧ παραιτούνται από το δικαίωμα υπαναχώρησης 14 ημερών κατά την ολοκλήρωση της αγοράς για άμεση πρόσβαση στο περιεχόμενο. Χρησιμοποιήστε το κουμπί επιστροφής χρημάτων εντός της εφαρμογής αντί για αντιστροφή χρέωσης. Οι αντιστροφές χρεώσεων μπορούν να περιορίσουν μόνιμα τον λογαριασμό σας. Η Stripe χειρίζεται την πληρωμή με ασφάλεια. Δεν βλέπουμε ποτέ τον πλήρη αριθμό της κάρτας σας.';

  @override
  String get premiumTermsOfService => 'Όροι παροχής υπηρεσιών';

  @override
  String get premiumPrivacyPolicy => 'Πολιτική απορρήτου';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Δεν ήταν δυνατή η έναρξη της ολοκλήρωσης αγοράς';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Κάτι πήγε στραβά κατά την έναρξη της ολοκλήρωσης αγοράς. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get premiumPlanUnavailable =>
      'Αυτό το πρόγραμμα δεν είναι διαθέσιμο. Επικοινωνήστε με την υποστήριξη.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Αυτό το πρόγραμμα δεν είναι διαθέσιμο. Επικοινωνήστε με τους διαχειριστές αυτής της παρουσίας.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Οι τιμές σε αυτή την έκδοση της εφαρμογής είναι λίγο υψηλότερες, επειδή το $percent κάθε πληρωμής πηγαίνει στο κόστος διανομής της.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Ολοκλήρωση πληρωμής';

  @override
  String get premiumCompletePaymentBody =>
      'Μεταβαίνετε τώρα στο Stripe για να ολοκληρώσετε την πληρωμή. Επιστρέψτε στο Fluxer μόλις την ολοκληρώσετε.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Επιλέξτε τρόπο πληρωμής';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Πληρώστε με Pix αυτόματο για να εξουσιοδοτήσετε επαναλαμβανόμενες χρεώσεις απευθείας από την τράπεζά σας στη Βραζιλία. Εναλλακτικά, επιλέξτε χρήση κάρτας για να εισαγάγετε μια πιστωτική κάρτα στην επόμενη οθόνη του Stripe.';

  @override
  String get premiumUsePix => 'Χρησιμοποιήστε Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Πληρώστε με UPI για να δημιουργήσετε μια ειδοποίηση συμμόρφωσης με την RBI από την ινδική τράπεζά σας. Εναλλακτικά, επιλέξτε χρήση κάρτας για να εισαγάγετε μια πιστωτική κάρτα στην επόμενη οθόνη του Stripe.';

  @override
  String get premiumUseUpi => 'Χρήση UPI';

  @override
  String get premiumUseCard => 'Χρήση κάρτας';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Δεν ήταν δυνατό το άνοιγμα της πύλης χρέωσης';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Κάτι πήγε στραβά κατά το άνοιγμα της πύλης χρέωσης. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Είστε ήδη Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Το Visionary περιλαμβάνει ήδη μόνιμη πρόσβαση, οπότε δεν χρειάζεται επαναλαμβανόμενη συνδρομή. Μπορείτε να αγοράσετε δώρα για άλλους.';

  @override
  String get premiumExistingSubscriptionTitle => 'Η συνδρομή υπάρχει ήδη';

  @override
  String get premiumExistingSubscriptionBody =>
      'Βρήκαμε μια υπάρχουσα συνδρομή Fluxer Plutonium για αυτόν τον λογαριασμό. Διαχειριστείτε την στην ασφαλή πύλη χρεώσεων για να ενημερώσετε τα στοιχεία πληρωμής ή να ελέγξετε την κατάσταση ανανέωσης. Αν μόλις πληρώσατε, περιμένετε ένα λεπτό και ξανανοίξτε αυτήν τη σελίδα.';

  @override
  String get premiumPurchasesDisabledTitle => 'Οι αγορές δεν είναι διαθέσιμες';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Οι αγορές έχουν απενεργοποιηθεί για αυτόν τον λογαριασμό. Επικοινωνήστε με το $supportEmail αν αυτό φαίνεται λάθος.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Οι αγορές έχουν απενεργοποιηθεί για αυτόν τον λογαριασμό. Επικοινωνήστε με τους διαχειριστές αυτής της παρουσίας αν αυτό φαίνεται λάθος.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Διεκδίκησε τον λογαριασμό σου για να αγοράσεις Fluxer Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Πρέπει να επαληθεύσεις το email σου πριν αγοράσεις το Fluxer Plutonium.';

  @override
  String get premiumPerkCommunities => 'Κοινότητες';

  @override
  String get premiumPerkMessageCharacterLimit => 'Όριο χαρακτήρων μηνύματος';

  @override
  String get premiumPerkBookmarkedMessages => 'Μηνύματα με σελιδοδείκτη';

  @override
  String get premiumPerkFileUploadSize => 'Μέγεθος αρχείου προς αποστολή';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Χρήση κινούμενων emoji';

  @override
  String get premiumPerkVideoQuality => 'Ποιότητα βίντεο';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Κινούμενα avatar και banner προφίλ';

  @override
  String get premiumPerkEarlyAccess => 'Πρόσβαση σε νέες λειτουργίες νωρίτερα';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Έως 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly ή $yearly';
  }

  @override
  String get storePlutoniumMonthSuffix => '/μήνα';

  @override
  String get storePlutoniumYearSuffix => '/έτος';

  @override
  String get storePlutoniumPriceOr => 'ή';

  @override
  String get storePlutoniumEmojiTitle => 'Τα emoji σας παντού';

  @override
  String get storePlutoniumEmojiBody =>
      'Χρησιμοποιήστε προσαρμοσμένα emoji και αυτοκόλλητα από οποιαδήποτε κοινότητά σας σε κάθε συνομιλία και κοινότητα όπου συμμετέχετε.';

  @override
  String get storePlutoniumProfileTitle => 'Ένα προφίλ που ξεχωρίζει';

  @override
  String get storePlutoniumProfileBody =>
      'Αποκτήστε κινούμενο avatar και banner, σήμα συνδρομητή, την τετραψήφια ετικέτα που θέλετε μετά το όνομα χρήστη σας* και ξεχωριστό προφίλ για κάθε κοινότητα.';

  @override
  String get storePlutoniumFilesTitle => 'Στείλτε αρχεία έως 500 MB';

  @override
  String get storePlutoniumFilesBody =>
      'Μοιραστείτε βίντεο πλήρους μήκους και μεγάλα αρχεία χωρίς να τα συρρικνώσετε πρώτα. Οι δωρεάν λογαριασμοί μπορούν να στείλουν έως και 25 MB.';

  @override
  String get storePlutoniumStreamTitle => 'Ροή σε 4K στα 60 FPS';

  @override
  String get storePlutoniumStreamBody =>
      'Μοιράσου την οθόνη ή την κάμερά σου σε έως 4K στα 60 καρέ ανά δευτερόλεπτο. Οι δωρεάν λογαριασμοί κάνουν streaming σε έως 720p στα 30.';

  @override
  String get storePlutoniumStreamTitleIos => 'Ροή σε υψηλότερη ποιότητα';

  @override
  String get storePlutoniumStreamBodyIos =>
      'Μοιραστείτε την οθόνη ή την κάμερά σας σε έως 1080p στα 60 καρέ ανά δευτερόλεπτο στην εφαρμογή και σε έως 4K στα 60 στην εφαρμογή για υπολογιστές. Οι δωρεάν λογαριασμοί κάνουν ροή σε έως 720p στα 30.';

  @override
  String get storePlutoniumManageHeading => 'Η συνδρομή σας';

  @override
  String get storePlutoniumCompareTitle => 'Σύγκριση Δωρεάν και Plutonium';

  @override
  String get storePlutoniumCompareMobileNote =>
      'Δεν είναι όλες αυτές οι λειτουργίες διαθέσιμες στην εφαρμογή για κινητά. Ορισμένες είναι διαθέσιμες μόνο στην έκδοση για υπολογιστές.';

  @override
  String get storePlutoniumNotAvailable => 'Μη διαθέσιμο';

  @override
  String get storePlutoniumAvailable => 'Διαθέσιμο';

  @override
  String get storePlutoniumCompareTag =>
      'Επιλέξτε τον 4ψήφιο αριθμό μετά το όνομα χρήστη σας*';

  @override
  String get storePlutoniumCompareProfile =>
      'Ένα ξεχωριστό προφίλ για κάθε κοινότητα';

  @override
  String get storePlutoniumCompareBadge => 'Σήμα συνδρομητή στο προφίλ σας';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Αποθηκευμένα φόντα βιντεοκλήσεων';

  @override
  String get storePlutoniumCompareCommunities =>
      'Κοινότητες στις οποίες μπορείτε να συμμετάσχετε';

  @override
  String get storePlutoniumCompareCharacters => 'Χαρακτήρες σε ένα μήνυμα';

  @override
  String get storePlutoniumCompareBookmarks =>
      'Μηνύματα που μπορείτε να αποθηκεύσετε';

  @override
  String get storePlutoniumCompareUpload =>
      'Μέγιστο μέγεθος αρχείου που μπορείτε να ανεβάσετε';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Στοιχεία πολυμέσων που μπορείτε να αποθηκεύσετε για αργότερα';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Χρήση κινούμενων emoji σε μηνύματα';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Χρησιμοποιήστε προσαρμοσμένα emoji και αυτοκόλλητα σε οποιαδήποτε κοινότητα';

  @override
  String get storePlutoniumCompareVideo =>
      'Ποιότητα βιντεοκλήσης και κοινής χρήσης οθόνης';

  @override
  String get storePlutoniumCompareAvatar =>
      'Κινούμενο avatar και banner προφίλ';

  @override
  String get storePlutoniumCompareEarlyAccess =>
      'Πρόωρη πρόσβαση σε νέες λειτουργίες';

  @override
  String get storePlutoniumCompareThemes =>
      'Προσαρμοσμένα θέματα για την εφαρμογή';

  @override
  String get storePlutoniumVideoFree => 'Έως 720p στα 30 FPS';

  @override
  String get storePlutoniumVideoPlutonium => 'Έως 4K στα 60 FPS';

  @override
  String get storePlutoniumVideoPlutoniumIos =>
      'Έως 1080p στα 60 FPS στην εφαρμογή, έως 4K στα 60 FPS σε υπολογιστή';

  @override
  String get storePlutoniumTagFootnote =>
      'Μπορείτε να επιλέξετε μόνο μια ετικέτα που δεν έχει ήδη κάποιος άλλος με το ίδιο όνομα χρήστη. Τα ονόματα χρήστη δεν κάνουν διάκριση πεζών-κεφαλαίων, οπότε τα Mina#4821 και mina#4821 θεωρούνται ίδια. Η ετικέτα #0000 είναι δεσμευμένη για τα μέλη Fluxer Visionary.';

  @override
  String get storePlutoniumTagFootnoteIos =>
      'Μπορείτε να επιλέξετε μόνο μια ετικέτα που δεν έχει ήδη κάποιος άλλος με το ίδιο όνομα χρήστη. Τα ονόματα χρήστη δεν κάνουν διάκριση πεζών-κεφαλαίων, οπότε τα Mina#4821 και mina#4821 θεωρούνται ίδια.';

  @override
  String get storePlutoniumLearnVisionary =>
      'Μάθετε περισσότερα για το Visionary.';

  @override
  String get storePlutoniumDonatePrompt =>
      'Θέλετε απλώς να υποστηρίξετε την ανάπτυξη ανοιχτού κώδικα του Fluxer; ';

  @override
  String get storePlutoniumDonateLink => 'Κάντε δωρεά αντ\' αυτού.';

  @override
  String get storePlutoniumHighlightsLead =>
      'Η συνδρομή χρηματοδοτεί το Fluxer και ξεκλειδώνει';

  @override
  String get storePlutoniumHighlightEmoji =>
      'Προσαρμοσμένα emoji και αυτοκόλλητα σε οποιαδήποτε συνομιλία';

  @override
  String get storePlutoniumHighlightProfile =>
      'Κινούμενο προφίλ, σήμα και προσαρμοσμένος 4ψήφιος αριθμός';

  @override
  String get storePlutoniumHighlightFiles => 'Μεταφορτώσεις έως 500 MB';

  @override
  String get storePlutoniumHighlightMessages =>
      'Αποστολή μηνυμάτων έως 4.000 χαρακτήρες';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Ένα ξεχωριστό προφίλ για κάθε κοινότητα';

  @override
  String get storePlutoniumHighlightsMore => 'Και άλλα πολλά';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Ανανεώνεται αυτόματα μέσω του Google Play μέχρι να ακυρώσετε.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Ανανεώνεται αυτόματα μέσω του App Store μέχρι να το ακυρώσετε.';

  @override
  String get storePlutoniumAppleEula => 'Τυπικοί Όροι Χρήσης της Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Επαναφορά αγορών';

  @override
  String get storePlutoniumRestoreDone =>
      'Η συνδρομή σας στο Plutonium επαναφέρθηκε.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Δεν υπάρχει συνδρομή Plutonium για επαναφορά σε αυτόν τον Apple Account.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Δεν ήταν δυνατή η επαναφορά των αγορών. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Έχετε ήδη συνδρομή Fluxer Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Ο Apple Account σε αυτήν τη συσκευή πληρώνει ήδη για Plutonium σε διαφορετικό λογαριασμό Fluxer.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Το Plutonium δεν προστέθηκε';

  @override
  String get storePlutoniumClaimFailedBody =>
      'Το App Store επιβεβαίωσε την αγορά σας, αλλά δεν ήταν δυνατή η προσθήκη του Plutonium σε αυτόν τον λογαριασμό. Πατήστε «Επαναφορά αγορών» για να δοκιμάσετε ξανά ή επικοινωνήστε με την υποστήριξη αν εξακολουθεί να μη λειτουργεί.';

  @override
  String storePlutoniumSavePercent(int percent) {
    return 'Εξοικονόμηση $percent%';
  }

  @override
  String get storePlutoniumWaiting =>
      'Η αγορά παραλήφθηκε. Το Plutonium θα εμφανιστεί εδώ μόλις ενεργοποιηθεί.';

  @override
  String get storePlutoniumApprovalPending =>
      'Η αγορά σας περιμένει έγκριση. Το Plutonium προστίθεται στον λογαριασμό σας μόλις εγκριθεί.';

  @override
  String get storePlutoniumLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση των προγραμμάτων Plutonium. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

  @override
  String get storePlutoniumRetry => 'Δοκιμάστε ξανά';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Το Visionary περιλαμβάνει ήδη μόνιμη πρόσβαση, οπότε δεν χρειάζεται επαναλαμβανόμενη συνδρομή.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Πίνακας Ελέγχου Απορρήτου';

  @override
  String get userSettingsNavAuthorizedApps => 'Εξουσιοδοτημένες εφαρμογές';

  @override
  String get userSettingsNavBlockedUsers => 'Μπλοκαρισμένοι χρήστες';

  @override
  String get userSettingsNavLinkedDevices => 'Συνδεδεμένες συσκευές';

  @override
  String get userSettingsNavConnections => 'Συνδέσεις';

  @override
  String get userSettingsNavLookAndFeel => 'Εμφάνιση & Αίσθηση';

  @override
  String get userSettingsNavAccessibility => 'Προσβασιμότητα';

  @override
  String get userSettingsNavChat => 'Συνομιλία';

  @override
  String get userSettingsNavAudioAndVideo => 'Ήχος και βίντεο';

  @override
  String get userSettingsNavShortcuts => 'Συντομεύσεις';

  @override
  String get audioAndVideoAudioSectionTitle => 'Ήχος';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Ρύθμισε το μικρόφωνο, τα ηχεία και την επεξεργασία φωνής σου.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Βίντεο';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Ρυθμίστε την ποιότητα της κάμερας και της κοινής χρήσης οθόνης σας.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Συμπεριφορά κατά τη διάρκεια κλήσης';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Έλεγχος των προτροπών επιβεβαίωσης κατά τη διάρκεια φωνητικών και βιντεοκλήσεων.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Input and output';

  @override
  String get audioAndVideoInputDeviceLabel => 'Συσκευή εισόδου';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Συσκευή εξόδου';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'Προεπιλογή';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Χρήση ηχείου';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Όταν είναι απενεργοποιημένο, ο ήχος αναπαράγεται από το ακουστικό ή τα συνδεδεμένα ακουστικά.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Ένταση εισόδου';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Ένταση εξόδου';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Επεξεργασία φωνής';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Εστιασμένη φωνή';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Προτείνεται. Καθαρίζει το μικρόφωνό σας για καθαρή ομιλία.';

  @override
  String get audioAndVideoDirectInputLabel => 'Απευθείας είσοδος';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Στέλνει τον ήχο σας χωρίς επεξεργασία. Ιδανικό αν χρησιμοποιείτε εξωτερικό λογισμικό ήχου.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Προσαρμοσμένο';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Προσαρμόστε κάθε ρύθμιση μόνοι σας: καταστολή θορύβου, ακύρωση ηχούς και ενίσχυση.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Καταστολή θορύβου';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Καμία';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Ακύρωση ηχούς';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Αυτόματος έλεγχος απολαβής';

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
  String get audioAndVideoMicTestSectionTitle => 'Δοκιμή μικροφώνου';

  @override
  String get audioAndVideoMicTestStartLabel => 'Έναρξη δοκιμής μικροφώνου';

  @override
  String get audioAndVideoMicTestStopLabel => 'Διακοπή δοκιμής μικροφώνου';

  @override
  String get audioAndVideoCameraLabel => 'Κάμερα';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Αντικατοπτρισμός κάμερας';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Ποιότητα κάμερας';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Ποιότητα κοινής χρήσης οθόνης';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Ρυθμός καρέ';

  @override
  String get audioAndVideoFrameRate15Label => '15 καρέ/δευτ.';

  @override
  String get audioAndVideoFrameRate30Label => '30 καρέ/δευτ';

  @override
  String get audioAndVideoFrameRate60Label => '60 καρέ/δευτ';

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
      'Μην ρωτάς όταν κρύβω την κάμερά μου';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Μην ρωτάς όταν κρύβω την κοινή χρήση οθόνης μου';

  @override
  String get userSettingsNavNotifications => 'Ειδοποιήσεις';

  @override
  String get notificationsGeneralSectionTitle => 'Γενικά';

  @override
  String get notificationsEnableNotificationsLabel =>
      'Ενεργοποίηση ειδοποιήσεων';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Λάβετε ειδοποιήσεις όταν λαμβάνετε μηνύματα. Ίσως χρειαστεί να επιτρέψετε τις ειδοποιήσεις για το $productName στις ρυθμίσεις της συσκευής σας. Για έλεγχο ανά κανάλι/ανά κοινότητα, ανοίξτε τις ρυθμίσεις ειδοποιήσεων από το μενού μιας κοινότητας.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Ενεργοποίηση ειδοποιήσεων στην επιφάνεια εργασίας';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Χρησιμοποιεί το κέντρο ειδοποιήσεων του λειτουργικού συστήματος. Για έλεγχο ανά κανάλι/κοινότητα, κάντε δεξί κλικ στο εικονίδιο μιας κοινότητας και ανοίξτε τις ρυθμίσεις ειδοποιήσεων.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Χρονικό όριο αδράνειας ειδοποιήσεων push';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return 'Το $productName αποφεύγει την αποστολή ειδοποιήσεων push στις κινητές σας συσκευές όταν βρίσκεστε στον υπολογιστή σας. Επιλέξτε πόση ώρα πρέπει να μείνετε ανενεργοί στον υπολογιστή πριν λάβετε ειδοποιήσεις push.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute λεπτό';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes λεπτά';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => 'Προτίμηση αναφορών';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Προτίμηση αναφοράς σε απάντηση';

  @override
  String get notificationsMentionNoPreferenceName => 'Καμία προτίμηση';

  @override
  String get notificationsMentionNoPreferenceDescription =>
      'Σεβαστείτε την πρόθεση του αποστολέα, χωρίς προειδοποίηση όταν ενεργοποιεί την αναφορά @';

  @override
  String get notificationsMentionPreferMentionName => 'Προτίμηση αναφοράς με @';

  @override
  String get notificationsMentionPreferMentionDescription =>
      'Από προεπιλογή οι απαντήσεις σάς κάνουν αναφορά (@mention) και ο αποστολέας προειδοποιείται αν το απενεργοποιήσει';

  @override
  String get notificationsMentionPreferNoMentionName =>
      'Προτίμηση χωρίς αναφορά με @';

  @override
  String get notificationsMentionPreferNoMentionDescription =>
      'Από προεπιλογή οι απαντήσεις παραλείπουν την αναφορά (@mention) και ο αποστολέας προειδοποιείται αν την ενεργοποιήσει';

  @override
  String get notificationsTtsSectionTitle =>
      'Ειδοποιήσεις μετατροπής κειμένου σε ομιλία';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Ενεργοποίηση αναπαραγωγής ομιλίας /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Αφήστε το /tts να διαβάσει το μήνυμά σας δυνατά. Η απενεργοποίηση της ρύθμισης διατηρεί αυτές τις εντολές ως κανονικό κείμενο.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Προσαρμόστε την ταχύτητα αναπαραγωγής στις ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Προσβασιμότητα';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Αυτόματη ανάγνωση μηνυμάτων';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Μετατρέπει το εισερχόμενο περιεχόμενο σε ομιλία, ανεξάρτητα από το αν προήλθε από το /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Όλα τα κανάλια';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Να διαβάζεται κάθε εισερχόμενο μήνυμα, ανεξάρτητα από το ποιο κανάλι είναι ανοιχτό.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Μόνο το ενεργό κανάλι';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Αφηγείται μόνο το κανάλι που βλέπετε. Η αφήγηση σάς ακολουθεί μεταξύ των καναλιών.';

  @override
  String get notificationsTtsModeNeverName => 'Ποτέ αυτόματα';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Να παραμένει σιωπηλό, εκτός αν κάποιος εκτελέσει το /tts χειροκίνητα.';

  @override
  String get notificationsTtsModeAriaLabel => 'Εκφώνηση όλων των μηνυμάτων';

  @override
  String get notificationsSoundsSectionTitle => 'Ήχοι';

  @override
  String get notificationsMasterVolumeLabel => 'Κύρια ένταση';

  @override
  String get notificationsMasterVolumeDescription =>
      'Ορίζει την ένταση για όλα τα ηχητικά εφέ. Οι μεμονωμένες ρυθμίσεις ήχου αγνοούν αυτήν την επιλογή.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Επαναφορά στην προεπιλεγμένη ένταση';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Απενεργοποίηση όλων των ήχων ειδοποιήσεων';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Οι υπάρχουσες ρυθμίσεις ήχου ειδοποιήσεων θα διατηρηθούν.';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Εμφάνιση περισσότερων ηχητικών εφέ';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Εμφάνιση λιγότερων ηχητικών εφέ';

  @override
  String get notificationsPreviewSound => 'Προεπισκόπηση ήχου';

  @override
  String get notificationsPerSoundVolumeTitle => 'Ένταση ανά ήχο';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Ορίστε προσαρμοσμένες εντάσεις για μεμονωμένους ήχους. Οι ήχοι χωρίς παράκαμψη ακολουθούν την κύρια ένταση.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Ενεργές παρακάμψεις έντασης ήχων: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Ακολουθεί κύρια ρύθμιση • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Επαναφορά $label στην κύρια ένταση';
  }

  @override
  String get notificationsResetAllOverrides => 'Επαναφορά όλων των παρακάμψεων';

  @override
  String notificationsMuteSound(String label) {
    return 'Σίγαση $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Άρση σίγασης $label';
  }

  @override
  String get notificationsSoundMessage => 'Ειδοποιήσεις μηνυμάτων κοινότητας';

  @override
  String get notificationsSoundDirectMessage =>
      'Ειδοποιήσεις απευθείας μηνυμάτων';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Ειδοποιήσεις μηνυμάτων τρέχοντος καναλιού';

  @override
  String get notificationsSoundMute => 'Σίγαση μικροφώνου';

  @override
  String get notificationsSoundUnmute => 'Κατάργηση σίγασης μικροφώνου';

  @override
  String get notificationsSoundDeaf => 'Σίγαση ήχου';

  @override
  String get notificationsSoundUndeaf => 'Κατάργηση σίγασης ήχου';

  @override
  String get notificationsSoundUserJoin => 'Ο χρήστης μπαίνει στο κανάλι';

  @override
  String get notificationsSoundUserLeave => 'Ο χρήστης αποχωρεί από το κανάλι';

  @override
  String get notificationsSoundUserMove => 'Ο χρήστης μετακίνησε το κανάλι';

  @override
  String get notificationsSoundViewerJoin => 'Ο θεατής μπαίνει στη ροή';

  @override
  String get notificationsSoundViewerLeave => 'Ο θεατής αποχωρεί από τη ροή';

  @override
  String get notificationsSoundVoiceDisconnect => 'Αποσύνδεση φωνής';

  @override
  String get notificationsSoundIncomingRing => 'Εισερχόμενη κλήση';

  @override
  String get notificationsSoundCameraOn => 'Κάμερα ενεργοποιημένη';

  @override
  String get notificationsSoundCameraOff => 'Κάμερα απενεργοποιημένη';

  @override
  String get notificationsSoundScreenShareStart =>
      'Έναρξη κοινής χρήσης οθόνης';

  @override
  String get notificationsSoundScreenShareStop =>
      'Διακοπή κοινής χρήσης οθόνης';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Δεν ήταν δυνατή η ενημέρωση του χρονικού ορίου ειδοποιήσεων push. Δοκιμάστε ξανά.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Δεν ήταν δυνατή η ενημέρωση της προτίμησης αναφοράς. Δοκιμάστε ξανά.';

  @override
  String get notificationsPermissionDeniedTitle =>
      'Οι ειδοποιήσεις έχουν αποκλειστεί';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Δεν ήταν δυνατή η ενεργοποίηση των ειδοποιήσεων. Επιτρέψτε την άδεια ειδοποιήσεων για να συνεχίσετε.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Πάροχος push';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Διανομέας';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Δεν έχει επιλεγεί';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Επιλογή διανομέα';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Αλλαγή διανομέα push';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Πύλη';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Background delivery';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restricted';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Background delivery restricted. Allow this app to run in the background so notifications arrive on time';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Αναμετάδοση Fluxer Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Σε χρήση';

  @override
  String get notificationsPushDeliveryRelayOff => 'Ανενεργό';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Δεν χρησιμοποιείται';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Αναμετάδοση ειδοποιήσεων push';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return 'Η $pushProvider παραδίδει ειδοποιήσεις push μόνο μέσω της δικής της υπηρεσίας, οπότε οι ειδοποιήσεις αυτής της συσκευής περνούν από την αναμετάδοση του Fluxer.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Χρήση της αναμετάδοσης push του Fluxer';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Αν το απενεργοποιήσετε, η εγγραφή push αυτής της συσκευής αφαιρείται και η συσκευή σταματά να λαμβάνει ειδοποιήσεις push.';

  @override
  String get pushRelayConsentTitle => 'Αναμετάδοση ειδοποιήσεων push';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return 'Η $pushProvider παραδίδει ειδοποιήσεις push μόνο μέσω της δικής της υπηρεσίας, οπότε οι ειδοποιήσεις αυτής της συσκευής περνούν από την αναμετάδοση του Fluxer.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Αποδεχτείτε τη ';

  @override
  String get pushRelayConsentNoticeLink =>
      'δήλωση απορρήτου της αναμετάδοσης push';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' για να ενεργοποιήσετε τις ειδοποιήσεις push σε αυτήν τη συσκευή. Χρειάζεται αποδοχή μία φορά ανά συσκευή.';

  @override
  String get pushRelayConsentAgree => 'Αποδοχή και συνέχεια';

  @override
  String get pushRelayConsentDecline => 'Όχι τώρα';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push notifications stay off for this account on this device. You can turn them on later with \"$settingLabel\" in notification settings.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Open settings';

  @override
  String get userSettingsNavLanguageAndTime => 'Γλώσσα & Ώρα';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Γλώσσα διεπαφής';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Επιλέξτε τη γλώσσα που θα χρησιμοποιείται σε όλη την εφαρμογή';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Μορφή ώρας';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Επιλέξτε πώς θα εμφανίζονται οι ώρες στην εφαρμογή';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Επιλογή μορφής ώρας';

  @override
  String get languageAndTimeTimeFormatAuto => 'Αυτόματα';

  @override
  String get languageAndTimeTimeFormat12Hour => '12ωρο';

  @override
  String get languageAndTimeTimeFormat24Hour => '24ωρο';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Μορφή ώρας της γλώσσας της εφαρμογής: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Μορφή ώρας του συστήματος: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Χρήση τοπικών ρυθμίσεων συστήματος για τη μορφή ώρας';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Αποτυχία ενημέρωσης μορφής ώρας';

  @override
  String get userSettingsNavDefaultApps => 'Προεπιλεγμένες εφαρμογές';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Πρόγραμμα περιήγησης Ιστού';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Επιλέξτε ποιο πρόγραμμα περιήγησης θα ανοίγει όταν πατάτε έναν σύνδεσμο.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Αν μια εφαρμογή είναι εγκατεστημένη για έναν ιστότοπο, οι σύνδεσμοι θα ανοίγουν πρώτα σε αυτήν την εφαρμογή.';

  @override
  String get defaultAppsWebBrowserInApp =>
      'Πρόγραμμα περιήγησης εντός εφαρμογής';

  @override
  String get defaultAppsWebBrowserExternal => 'Εξωτερικό πρόγραμμα περιήγησης';

  @override
  String get userSettingsNavAppIcon => 'Εικονίδιο εφαρμογής';

  @override
  String get appIconSectionTitle => 'Εικονίδιο εφαρμογής';

  @override
  String get appIconSectionDescription =>
      'Επιλέξτε ποιο εικονίδιο θα εμφανίζεται στην αρχική σας οθόνη.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Επιλέξτε ποιο εικονίδιο θα εμφανίζεται στην αρχική σας οθόνη. Η αλλαγή του εικονιδίου επανεκκινεί την εφαρμογή.';

  @override
  String get appIconAndroidChangeTitle => 'Αλλαγή εικονιδίου εφαρμογής;';

  @override
  String appIconAndroidChangeDescription(String productName) {
    return '$productName will restart to apply the new home screen icon.';
  }

  @override
  String get appIconAndroidChangeConfirm => 'Αλλαγή εικονιδίου';

  @override
  String get appIconOptionDefault => 'Προεπιλογή';

  @override
  String get appIconOptionStarfield => 'Αστρικό πεδίο';

  @override
  String get appIconOptionSweden => 'Σουηδία';

  @override
  String get appIconOptionGreyscale => 'Αποχρώσεις του γκρι';

  @override
  String get appIconOptionRainbow => 'Ουράνιο τόξο';

  @override
  String get appIconOptionWaves => 'Κύματα';

  @override
  String get appIconOptionChromaticAberration => 'Χρωματική εκτροπή';

  @override
  String get appIconOptionDefaultBrutalist => 'Μπρουταλιστικό';

  @override
  String get appIconOptionGreyscaleBrutalist =>
      'Μπρουταλιστικό σε αποχρώσεις του γκρι';

  @override
  String get appIconUnsupported =>
      'Η αλλαγή του εικονιδίου της εφαρμογής δεν είναι διαθέσιμη σε αυτήν τη συσκευή.';

  @override
  String get userSettingsNavAdvanced => 'Για προχωρημένους';

  @override
  String get advancedPerformanceReportingTitle => 'Αναφορές απόδοσης';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Share crash and performance data to help fix bugs in this app. This is off by default.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Αποστολή αναφορών σφαλμάτων και απόδοσης';

  @override
  String get advancedCrashReportingDescription =>
      'Reports go to the error tracker this build was set up with, even when you\'re signed in to another instance. They\'re linked to a random ID for this install and don\'t include your account ID, instance names or message content.';

  @override
  String get observabilityReportingConsentTitle =>
      'Βοηθήστε στη διόρθωση σφαλμάτων';

  @override
  String get observabilityReportingConsentSubtitle =>
      'The app closed unexpectedly. Sending a crash report helps us find and fix the problem faster.';

  @override
  String get observabilityReportingConsentBody =>
      'Reports include crash logs, errors, performance data, network request timings and the screens and taps that led up to a problem, linked to a random ID for this install. They never include message content, and they go only to the error tracker this build was set up with. You can turn this off at any time.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Για να το ενεργοποιήσετε αργότερα, ανοίξτε Ρυθμίσεις → Για προχωρημένους → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree =>
      'Αποστολή αναφορών σφαλμάτων';

  @override
  String get observabilityReportingConsentDecline => 'Να μην ερωτηθώ ξανά';

  @override
  String get observabilityReportingConsentNotNow => 'Όχι τώρα';

  @override
  String get advancedSettingsConfigure => 'Διαμόρφωση';

  @override
  String get advancedSettingsCategoryPrivacy => 'Απόρρητο';

  @override
  String get advancedSettingsCategoryAppearance => 'Εμφάνιση';

  @override
  String get advancedSettingsCategoryAccessibility => 'Προσβασιμότητα';

  @override
  String get advancedSettingsCategoryChat => 'Συνομιλία';

  @override
  String get advancedSettingsCategoryMedia => 'Πολυμέσα';

  @override
  String get advancedSettingsCategoryVoice => 'Φωνή';

  @override
  String get advancedSettingsCategoryDeveloper => 'Προγραμματιστής';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Ενεργοποίηση επιλογής κειμένου';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Να επιτρέπεται η επιλογή κειμένου στην εφαρμογή';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Ενεργοποίηση μικρογραφιών προεπισκόπησης βίντεο';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Μικρογραφία ή ζωντανό καρέ κατά τη μετακίνηση στο βίντεο';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Απτική ανάδραση';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Δόνηση για αγγίγματα και ενέργειες. Δεν συγχρονίζεται μεταξύ συσκευών.';

  @override
  String get advancedSettingShowNekoLabel => 'Εμφάνιση Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Γάτα Neko που κυνηγά τον κέρσορά σου';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Εμφάνιση Neko στην εισαγωγή συνομιλίας σας';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Κίνηση ζουμ κατά την εκκίνηση';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Σμίκρυνση του λογότυπου κατά την έξοδο από την οθόνη εκκίνησης';

  @override
  String get advancedSettingSplashQuotesLabel =>
      'Αποφθέγματα στην οθόνη εκκίνησης';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Εμφάνιση ενός τυχαίου αποφθέγματος στην οθόνη εκκίνησης. Δεν συγχρονίζεται μεταξύ συσκευών.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Υποδείξεις πληκτρολογίου';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Υποδείξεις συντομεύσεων πληκτρολογίου στις επεξηγήσεις';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Ενεργοποίηση αγαπημένων';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Εμφάνιση των αγαπημένων σε όλη την εφαρμογή';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Συμπεριφορά εισόδου σε φωνητικό κανάλι';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Επιβεβαίωση ή διπλό κλικ για συμμετοχή σε φωνητικά κανάλια της κοινότητας';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Απαίτηση διπλού κλικ για είσοδο σε φωνητικά κανάλια';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Επιβεβαίωση πριν την είσοδο σε φωνητικά κανάλια';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Αυτόματη αποστολή GIF όταν επιλεγεί';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Αυτόματη αποστολή GIF από τον επιλογέα χωρίς επιβεβαίωση';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'Αποθήκευση αγαπημένων GIF ως αποθηκευμένα πολυμέσα';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Επιλέξτε πώς αποθηκεύονται τα αγαπημένα GIF με αστέρι';

  @override
  String get advancedSettingMediaButtonsLabel => 'Κουμπιά πολυμέσων';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Προσαρμόστε ποια κουμπιά και ενδείξεις εμφανίζονται στα συνημμένα πολυμέσα και στις ενσωματώσεις';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Ανέβασμα συνημμένων πριν από την αποστολή';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Έναρξη αποστολής των συνημμένων μόλις προστεθούν στο πλαίσιο μηνύματος';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Αφαίρεση παραμέτρων παρακολούθησης από URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Αυτόματη αφαίρεση παραμέτρων παρακολούθησης από URL στα μηνύματα που στέλνετε';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Εμπιστοσύνη σε όλους τους εξωτερικούς συνδέσμους';

  @override
  String get advancedSettingSearchEnginesLabel => 'Μηχανές αναζήτησης';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Διαμόρφωση των μηχανών αναζήτησης που χρησιμοποιούνται για το επιλεγμένο κείμενο';

  @override
  String get advancedSettingTranslatorsLabel => 'Μεταφραστές';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Διαμόρφωση των παρόχων μετάφρασης που χρησιμοποιούνται για το επιλεγμένο κείμενο';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Αντίστροφη αναζήτηση εικόνας';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Πάροχοι αντίστροφης αναζήτησης εικόνων';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Γραμμή ενεργειών μηνύματος';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Προσαρμόστε τη γραμμή ενεργειών που εμφανίζεται όταν περνάτε το ποντίκι πάνω από τα μηνύματα';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Αυτόματη συμπλήρωση εκφράσεων';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Επιλέξτε τι εμφανίζεται όταν πληκτρολογείτε άνω και κάτω τελεία στο πεδίο εισαγωγής μηνυμάτων';

  @override
  String get advancedSettingInputButtonsLabel => 'Κουμπιά εισαγωγής μηνυμάτων';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Επιλέξτε ποια κουμπιά θα εμφανίζονται στην περιοχή εισαγωγής μηνυμάτων';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Κύλιση προς τα κάτω κατά την αποστολή μηνύματος';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Επιλέξτε πώς θα μετακινούνται τα μηνύματα στη συνομιλία μετά την αποστολή τους';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Παράλειψη επιβεβαίωσης \"Επισήμανση όλων ως αναγνωσμένων\"';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Σήμανση όλων των μη αναγνωσμένων καναλιών εισερχομένων ως αναγνωσμένων αμέσως, χωρίς επιβεβαίωση';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Απόκρυψη καναλιών σε σίγαση από προεπιλογή';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Απόκρυψη καναλιών που έχετε θέσει σε σίγαση από τις πλαϊνές μπάρες κοινοτήτων';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Εμφάνιση ένδειξης GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Εμφάνιση ένδειξης λήξης συνημμένου';

  @override
  String get advancedSettingShowMediaDeleteLabel =>
      'Εμφάνιση κουμπιού διαγραφής';

  @override
  String get advancedSettingShowMediaDownloadLabel => 'Εμφάνιση κουμπιού λήψης';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Εμφάνιση κουμπιού αγαπημένων';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Εμφάνιση κουμπιού απόκρυψης ενσωματώσεων';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Εμφάνιση γραμμής ενεργειών μηνύματος';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Να εμφανίζεται μόνο το κουμπί \"Περισσότερα\"';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Εμφάνιση γρήγορων αντιδράσεων';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Ενεργοποίηση Shift για επέκταση';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Εμφάνιση προεπιλεγμένων emoji στην αυτόματη συμπλήρωση εκφράσεων';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Εμφάνιση προσαρμοσμένων emoji στην αυτόματη συμπλήρωση εκφράσεων';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Εμφάνιση αυτοκόλλητων στην αυτόματη συμπλήρωση εκφράσεων';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Εμφάνιση αποθηκευμένων πολυμέσων στην αυτόματη συμπλήρωση εκφράσεων';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Εμφάνιση κουμπιού GIF';

  @override
  String get advancedSettingShowMediaButtonLabel =>
      'Εμφάνιση κουμπιού πολυμέσων';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Εμφάνιση κουμπιού αυτοκόλλητων';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Εμφάνιση κουμπιού emoji';

  @override
  String get advancedSettingShowSendButtonLabel =>
      'Εμφάνιση κουμπιού αποστολής';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Εμφάνιση ειδοποιήσεων νέων συσκευών';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Εμφάνιση ειδοποίησης για νέες συσκευές ήχου';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Έλεγχοι έντασης σύνδεσης';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Εμφάνιση ρυθμιστικών έντασης ήχου συμμετεχόντων ανά συσκευή στα μενού φωνής';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Συμπεριφορά προεπισκόπησης κοινής χρήσης οθόνης';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Συμπεριφορά προεπισκόπησης, ξεχωριστού παραθύρου και μικρογραφίας ροής';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Κωδικοποιητής κοινής χρήσης οθόνης';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Κωδικοποιητής βίντεο για κοινή χρήση οθόνης';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Αυτόματο (προτείνεται)';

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
      'Παύση της προεπισκόπησης κοινής χρήσης οθόνης στο παρασκήνιο';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Απόκρυψη μικρογραφίας προεπισκόπησης της ροής μου';

  @override
  String get advancedSettingDeveloperModeLabel =>
      'Ενεργοποίηση λειτουργίας προγραμματιστή';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Ενεργοποίηση λειτουργίας προγραμματιστή';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Προεπιλεγμένη μηχανή αναζήτησης';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Επιλέξτε ποια μηχανή αναζήτησης θα χρησιμοποιείται από προεπιλογή κατά την αναζήτηση επιλεγμένου κειμένου.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Ενσωματωμένες μηχανές αναζήτησης';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Ενεργοποιήστε ή απενεργοποιήστε τις ενσωματωμένες μηχανές αναζήτησης. Οι ενεργοποιημένες μηχανές εμφανίζονται στο μενού περιβάλλοντος μηνύματος όταν επιλέγεται κείμενο.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Προσαρμοσμένες μηχανές αναζήτησης';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Προσθέστε τις δικές σας μηχανές αναζήτησης με ένα προσαρμοσμένο μοτίβο URL. Χρησιμοποιήστε το \'$query\' ως σύμβολο κράτησης θέσης για το κείμενο αναζήτησης.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel =>
      'Προσθήκη μηχανής αναζήτησης';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Ενεργοποιήστε τουλάχιστον μία μηχανή αναζήτησης παρακάτω.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Κατάργηση μηχανής αναζήτησης';

  @override
  String get advancedSettingDefaultTranslatorLabel =>
      'Προεπιλεγμένος μεταφραστής';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Επιλέξτε ποιος μεταφραστής θα χρησιμοποιείται από προεπιλογή κατά τη μετάφραση επιλεγμένου κειμένου.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel =>
      'Ενσωματωμένοι μεταφραστές';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Ενεργοποιήστε ή απενεργοποιήστε τους ενσωματωμένους μεταφραστές. Οι ενεργοποιημένοι μεταφραστές εμφανίζονται στο μενού περιβάλλοντος μηνύματος όταν επιλέγεται κείμενο.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Προσαρμοσμένοι μεταφραστές';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Προσθέστε τους δικούς σας μεταφραστές με ένα προσαρμοσμένο μοτίβο URL. Χρησιμοποιήστε το \'$query\' ως σύμβολο κράτησης θέσης για το κείμενο προς μετάφραση.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Προσθήκη μεταφραστή';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Ενεργοποιήστε τουλάχιστον έναν μεταφραστή παρακάτω.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Κατάργηση μεταφραστή';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Προεπιλεγμένη αντίστροφη αναζήτηση εικόνας';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Επιλέξτε ποια υπηρεσία αντίστροφης αναζήτησης εικόνων θα χρησιμοποιείται από προεπιλογή κατά την αναζήτηση μιας εικόνας.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Ενσωματωμένη αντίστροφη αναζήτηση εικόνας';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Ενεργοποιήστε ή απενεργοποιήστε τους ενσωματωμένους παρόχους αντίστροφης αναζήτησης εικόνων. Οι ενεργοποιημένοι πάροχοι εμφανίζονται στις επιλογές των εικόνων.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Προσαρμοσμένη αντίστροφη αναζήτηση εικόνων';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Προσθέστε τους δικούς σας παρόχους αναζήτησης εικόνων με ένα προσαρμοσμένο μοτίβο URL. Χρησιμοποιήστε το \'$url\' ως σύμβολο κράτησης θέσης για τη διεύθυνση URL της εικόνας.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Προσθήκη αντίστροφης αναζήτησης εικόνων';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Αναζήτηση με $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Μετάφραση με $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Ενεργοποιήστε τουλάχιστον έναν πάροχο αντίστροφης αναζήτησης εικόνων παρακάτω.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Κατάργηση αντίστροφης αναζήτησης εικόνας';

  @override
  String get advancedSettingAddSearchEngineTitle =>
      'Προσθήκη μηχανής αναζήτησης';

  @override
  String get advancedSettingEditSearchEngineTitle =>
      'Επεξεργασία μηχανής αναζήτησης';

  @override
  String get advancedSettingAddTranslatorTitle => 'Προσθήκη παρόχου μετάφρασης';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Επεξεργασία παρόχου μετάφρασης';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Προσθήκη μηχανής αντίστροφης αναζήτησης εικόνων';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Επεξεργασία μηχανής αντίστροφης αναζήτησης εικόνων';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Όνομα';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Μοτίβο URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Η μηχανή αναζήτησής μου';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Ο μεταφραστής μου';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Η αντίστροφη αναζήτηση εικόνων μου';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Χρησιμοποιήστε το \'$query\' όπου πρέπει να εισαχθεί το κείμενο αναζήτησης.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Χρησιμοποιήστε το \'$query\' όπου πρέπει να εισαχθεί το κείμενο προς μετάφραση.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Χρησιμοποιήστε το \'$url\' όπου πρέπει να εισαχθεί η διεύθυνση URL της εικόνας.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Απαιτείται όνομα.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Απαιτείται μοτίβο URL.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Το μοτίβο URL πρέπει να περιέχει το placeholder \'$query\'.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Το μοτίβο URL πρέπει να περιέχει το placeholder \'$url\'.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Το μοτίβο URL πρέπει να είναι έγκυρο URL.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Προσθήκη';

  @override
  String get advancedSettingEditSearchProviderAction => 'Επεξεργασία';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Αφαίρεση';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Είστε σίγουροι ότι θέλετε να αφαιρέσετε το $engineName;';
  }

  @override
  String get userSettingsNavApplications => 'Εφαρμογές';

  @override
  String get userSettingsNavAppLogs => 'Αρχεία Καταγραφής Εφαρμογής';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Πολιτική απορρήτου της εφαρμογής Fluxer';

  @override
  String get userSettingsTitle => 'Ρυθμίσεις';

  @override
  String get userSettingsCopyAppInfo => 'Αντιγραφή πληροφοριών εφαρμογής';

  @override
  String get userSettingsNavDeveloperTools => 'Εργαλεία προγραμματιστή';

  @override
  String get userSettingsNavLimitsConfig => 'Ρύθμιση Ορίων';

  @override
  String get userSettingsNavFeatureFlags => 'Σημαίες Λειτουργιών';

  @override
  String get userSettingsNavHelp => 'Βοήθεια και υποστήριξη';

  @override
  String get userSettingsNavWhatsNew => 'Τι νέο υπάρχει';

  @override
  String get userSettingsJoinFluxerLabs => 'Εγγραφή στο Fluxer Labs';

  @override
  String get userSettingsGiveFeedback => 'Αποστολή σχολίων';

  @override
  String get userSettingsNavAppLicenses => 'Άδειες εφαρμογής';

  @override
  String get userSettingsAppLicensesDescription =>
      'Λογισμικό ανοιχτού κώδικα που χρησιμοποιείται από αυτήν την εφαρμογή. Αυτή η εφαρμογή είναι χτισμένη με Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Δεν ήταν δυνατή η φόρτωση των αδειών χρήσης της εφαρμογής.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count άδειες',
      one: '$count άδεια',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Αποσύνδεση';

  @override
  String get userSettingsLogOutConfirmTitle => 'Αποσύνδεση;';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Μπορείτε να συνδεθείτε ξανά οποιαδήποτε στιγμή.';

  @override
  String get quickSwitcherTabSearch => 'Αναζήτηση';

  @override
  String get quickSwitcherTabFriends => 'Φίλοι';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Αναζήτηση καναλιών, ατόμων ή κοινοτήτων';

  @override
  String get quickSwitcherSearchFriends => 'Αναζήτηση φίλων';

  @override
  String get quickSwitcherNoMatchesFound => 'Δεν βρέθηκαν αποτελέσματα';

  @override
  String get quickSwitcherEmptyHint =>
      'Δοκιμάστε άλλο όνομα ή χρησιμοποιήστε τα προθέματα @ / # / ! / * για να φιλτράρετε τα αποτελέσματα.';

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
  String get quickSwitcherSectionPeople => 'Άτομα';

  @override
  String get quickSwitcherSectionGroupMessages => 'Ομαδικά μηνύματα';

  @override
  String get quickSwitcherSectionTextChannels => 'Κανάλια κειμένου';

  @override
  String get quickSwitcherSectionThreads => 'Νήματα';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Φωνητικά κανάλια';

  @override
  String get quickSwitcherSectionCommunities => 'Κοινότητες';

  @override
  String get quickSwitcherSectionSettings => 'Ρυθμίσεις';

  @override
  String get quickSwitcherHomeLabel => 'Αρχική';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Απευθείας μηνύματα';

  @override
  String get quickSwitcherFavoritesLabel => 'Αγαπημένα';

  @override
  String get quickSwitcherUserSettingsLabel => 'Ρυθμίσεις χρήστη';

  @override
  String get quickSwitcherNotificationsLabel => 'Ειδοποιήσεις';

  @override
  String get quickSwitcherBookmarksLabel => 'Σελιδοδείκτες';

  @override
  String get savedMessagesEmptyTitle => 'Χωρίς σελιδοδείκτες';

  @override
  String get savedMessagesEmptyBody =>
      'Προσθέστε σελιδοδείκτες σε μηνύματα για να τα αποθηκεύσετε για αργότερα.';

  @override
  String get savedMessagesEndBody => 'Δεν υπάρχει κάτι άλλο εδώ.';

  @override
  String get savedMessagesRemoveTooltip => 'Κατάργηση σελιδοδείκτη';

  @override
  String get savedMessagesAddedToast => 'Προστέθηκε στους σελιδοδείκτες';

  @override
  String get savedMessagesRemovedToast => 'Αφαιρέθηκε από τους σελιδοδείκτες';

  @override
  String get quickSwitcherMentionsLabel => 'Αναφορές';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Δεν υπάρχουν φίλοι ακόμα';

  @override
  String get quickSwitcherFriendsEmptyHint =>
      'Πρόσθεσε έναν φίλο για να ξεκινήσεις.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Κανένας φίλος δεν ταιριάζει με αυτήν την αναζήτηση';

  @override
  String get quickSwitcherFriendsNoMatchHint =>
      'Δοκιμάστε ένα διαφορετικό όνομα.';

  @override
  String get quickSwitcherSearchAliasUser => 'Χρήστης';

  @override
  String get quickSwitcherSearchAliasYou => 'Εσείς';

  @override
  String get quickSwitcherSearchAliasDm => 'DM';

  @override
  String get quickSwitcherSearchAliasDms => 'DM';

  @override
  String get quickSwitcherSearchAliasMessages => 'Μηνύματα';

  @override
  String get quickSwitcherSearchAliasFav => 'Αγαπ.';

  @override
  String get quickSwitcherSearchAliasStarred => 'Αστέρια';

  @override
  String get quickSwitcherSearchAliasInbox => 'Εισερχόμενα';

  @override
  String get quickSwitcherSearchAliasSaved => 'Αποθηκευμένη';

  @override
  String get uiClose => 'Κλείσιμο';

  @override
  String get chatJumpToBottom => 'Μετάβαση στο κάτω μέρος';

  @override
  String get chatUnreadDividerNew => 'Νέα';

  @override
  String get uiConfirm => 'Επιβεβαίωση';

  @override
  String get uiUnderstood => 'Το κατάλαβα';

  @override
  String get uiLoading => 'Φόρτωση';

  @override
  String get uiSearch => 'Αναζήτηση';

  @override
  String get uiStartCall => 'Έναρξη κλήσης';

  @override
  String get uiStartVideoCall => 'Έναρξη βιντεοκλήσης';

  @override
  String get uiPlay => 'Αναπαραγωγή';

  @override
  String get uiPause => 'Παύση';

  @override
  String get uiDownload => 'Λήψη';

  @override
  String get uiMoreActions => 'Περισσότερες ενέργειες';

  @override
  String get uiUnsavedChanges => 'Μη αποθηκευμένες αλλαγές';

  @override
  String get uiReset => 'Επαναφορά';

  @override
  String get uiUnsavedChangesCareful => 'Careful — you have unsaved changes';

  @override
  String get uiSaveChanges => 'Save changes';

  @override
  String get uiOpenColorPicker => 'Άνοιγμα επιλογέα χρώματος';

  @override
  String get uiSelectPlaceholder => 'Επιλογή';

  @override
  String get uiSearchPlaceholder => 'Αναζήτηση';

  @override
  String get uiNoOptionsFound => 'Δεν βρέθηκαν επιλογές';

  @override
  String get uiDismissNotification => 'Απόρριψη ειδοποίησης';

  @override
  String get uiColorPickerTitle => 'Επιλογή χρώματος';

  @override
  String get mentionConfirmTitle => 'Να γίνει αναφορά σε όλους;';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Αυτό θα ειδοποιήσει $count μέλη. Συνέχεια;';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Αυτό θα ειδοποιήσει $count μέλη σε σύνδεση. Συνέχεια;';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Αυτό θα ειδοποιήσει $count μέλη με τον ρόλο $roleName. Συνέχεια;';
  }

  @override
  String get mentionConfirmButton => 'Αναφορά';

  @override
  String get composerEmojiUnavailable =>
      'Δεν μπορείτε να χρησιμοποιήσετε αυτό το emoji εδώ.';

  @override
  String get instanceUrlLabel => 'Διεύθυνση URL παρουσίας';

  @override
  String get instanceUrlPlaceholder => 'chat.example.org';

  @override
  String get instanceUrlHelper =>
      'Enter the exact address of the instance you want to use, such as chat.example.org or 203.0.113.5:8443.';

  @override
  String get resetToDefaultInstance => 'Reset to default instance';

  @override
  String get instanceConnect => 'Σύνδεση';

  @override
  String get instanceConnecting => 'Σύνδεση…';

  @override
  String get instanceConnectFailed => 'Αποτυχία σύνδεσης στην παρουσία';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Δεν ήταν δυνατή η σύνδεση στο $domain. Δοκιμάστε ξανά.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Δεν ήταν δυνατή η ανάγνωση των ρυθμίσεων αυτής της παρουσίας. Ελέγξτε τη διεύθυνση και δοκιμάστε ξανά.';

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
      'Δεν είναι δυνατή η χρήση αυτής της παρουσίας';

  @override
  String get instanceCompatibilityRetry => 'Δοκιμάστε ξανά';

  @override
  String get instanceCompatibilityUpdateApp => 'Ενημέρωση εφαρμογής';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Ελέγξτε τη σελίδα κατάστασης για ενημερώσεις.';

  @override
  String get instanceCompatibilityStatusPageLink => 'σελίδα κατάστασης';

  @override
  String get recentInstances => 'Πρόσφατες παρουσίες';

  @override
  String removeRecentInstance(String domain) {
    return 'Αφαίρεση του $domain από τις πρόσφατες παρουσίες';
  }

  @override
  String get instanceSheetTitle => 'Σύνδεση στην παρουσία';

  @override
  String get changeInstance => 'Αλλαγή';

  @override
  String get instanceConnectionRequired =>
      'Συνδεθείτε στην παρουσία για να συνδεθείτε';

  @override
  String get guildNavbarDirectMessages => 'Απευθείας μηνύματα';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'Εξερεύνηση κοινοτήτων';

  @override
  String get discoveryExplore => 'Εξερεύνηση';

  @override
  String get discoveryExplorePublicCommunities =>
      'Εξερεύνηση δημόσιων κοινοτήτων';

  @override
  String get discoveryListingSubheading =>
      'Θέλετε να καταχωρήσετε την κοινότητά σας εδώ; Υποβάλετε αίτηση εάν πληροίτε τις απαιτήσεις στις ρυθμίσεις της κοινότητάς σας > Εξερεύνηση.';

  @override
  String get discoverySearchCommunities => 'Αναζήτηση κοινοτήτων';

  @override
  String get discoveryFilterByLanguage => 'Φιλτράρισμα κατά γλώσσα';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtering by $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Search results for “$query”';
  }

  @override
  String get discoveryAllLanguages => 'Όλες οι γλώσσες';

  @override
  String get discoveryAllCategories => 'Όλα';

  @override
  String get discoveryCategoryGaming => 'Παιχνίδια';

  @override
  String get discoveryCategoryMusic => 'Μουσική';

  @override
  String get discoveryCategoryEntertainment => 'Ψυχαγωγία';

  @override
  String get discoveryCategoryEducation => 'Εκπαίδευση';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Επιστήμη και τεχνολογία';

  @override
  String get discoveryCategoryContentCreator => 'Δημιουργός περιεχομένου';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime και manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Ταινίες και τηλεόραση';

  @override
  String get discoveryCategoryOther => 'Άλλο';

  @override
  String get discoveryNoCommunitiesMatch => 'Δεν βρέθηκαν κοινότητες.';

  @override
  String get discoveryJoinCommunity => 'Συμμετοχή στην κοινότητα';

  @override
  String get discoveryOpenCommunity => 'Open community';

  @override
  String get discoveryPublicCommunity => 'Public community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Preview $communityName';
  }

  @override
  String get discoveryJoined => 'Συμμετείχατε';

  @override
  String discoveryOnlineCount(String count) {
    return '$count σε σύνδεση';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString μέλη',
      one: '$countString μέλος',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Χωρίς περιγραφή.';

  @override
  String get discoveryCommunities => 'Κοινότητες';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Δεν ήταν δυνατή η συμμετοχή σε αυτήν την κοινότητα';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Κάτι πήγε στραβά. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get discoveryJoinErrorFullTitle => 'Αυτή η κοινότητα είναι πλήρης';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Αυτή η κοινότητα έχει φτάσει το όριο μελών της, οπότε δεν μπορείτε να συμμετάσχετε αυτήν τη στιγμή.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Έχετε φτάσει το όριο κοινοτήτων';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Έχετε φτάσει τον μέγιστο αριθμό κοινοτήτων. Αποχωρήστε από μία και δοκιμάστε ξανά.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Δεν μπορείτε να μπείτε σε αυτήν την κοινότητα';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Έχετε αποκλειστεί από αυτήν την κοινότητα.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Αυτή η κοινότητα δεν είναι πλέον διαθέσιμη';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Ενδέχεται να έχει αφαιρεθεί από την Εξερεύνηση ή να έχει απενεργοποιήσει τις νέες συμμετοχές. Ανανεώστε τη σελίδα και δεν θα τη δείτε ξανά.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Προχωράτε πολύ γρήγορα';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Παρακαλώ περιμένετε λίγο και δοκιμάστε ξανά.';

  @override
  String get guildNavbarAddCommunity => 'Προσθήκη κοινότητας';

  @override
  String get guildNavbarHelp => 'Βοήθεια';

  @override
  String get scrollIndicatorNew => 'Νέο';

  @override
  String get scrollIndicatorNewMessages => 'Νέα μηνύματα';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Σύμπτυξη $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'επιλεγμένο';

  @override
  String get guildNavbarGuildUnread => 'μη αναγνωσμένο';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αναφορές',
      one: '$count αναφορά',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'σε σίγαση';

  @override
  String get authShowPassword => 'Εμφάνιση κωδικού';

  @override
  String get authHidePassword => 'Απόκρυψη κωδικού';

  @override
  String get authCheckStillWorking => 'Επεξεργασία…';

  @override
  String get authVerificationFailed =>
      'Δεν ήταν δυνατή η ολοκλήρωση της επαλήθευσης. Δοκιμάστε ξανά.';

  @override
  String get chatLoadingMessages => 'Φόρτωση μηνυμάτων';

  @override
  String get friendsMessageFriend => 'Μήνυμα';

  @override
  String get friendsFriendActions => 'Ενέργειες φίλου';

  @override
  String get friendsAcceptRequest => 'Αποδοχή αιτήματος φιλίας';

  @override
  String get friendsDeclineRequest => 'Απόρριψη αιτήματος φιλίας';

  @override
  String get friendsCancelRequest => 'Ακύρωση αιτήματος φιλίας';

  @override
  String get friendsOpenInbox => 'Εισερχόμενα';

  @override
  String get friendsPageTitle => 'Οι φίλοι μου';

  @override
  String get friendsActiveNowTitle => 'Ενεργοί τώρα';

  @override
  String get friendsActiveNowEmptyTitle => 'Έχει ησυχία τώρα...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Όταν οι φίλοι σου είναι ενεργοί σε φωνητικά κανάλια, η δραστηριότητά τους θα εμφανίζεται εδώ.';

  @override
  String get friendsTabOnline => 'Σε σύνδεση';

  @override
  String get friendsTabAll => 'Όλα';

  @override
  String get friendsTabPending => 'Σε εκκρεμότητα';

  @override
  String get friendsTabBlocked => 'Μπλοκαρισμένοι';

  @override
  String get friendsSearchOnline => 'Αναζήτηση συνδεδεμένων φίλων';

  @override
  String get friendsSearchAll => 'Αναζήτηση φίλων';

  @override
  String get friendsSearchPending => 'Αναζήτηση αιτημάτων σε εκκρεμότητα';

  @override
  String get friendsSearchBlocked => 'Αναζήτηση μπλοκαρισμένων χρηστών';

  @override
  String get friendsEmptySearchTitle =>
      'Κανένας φίλος δεν ταιριάζει με αυτήν την αναζήτηση';

  @override
  String get friendsEmptySearchBody =>
      'Δοκιμάστε άλλο όνομα ή ελέγξτε την ορθογραφία.';

  @override
  String get friendsEmptyOnlineTitle => 'Κανένας φίλος σε σύνδεση';

  @override
  String get friendsEmptyOnlineBody => 'Όταν συνδεθούν, θα εμφανιστούν εδώ.';

  @override
  String get friendsEmptyAllTitle => 'Δεν υπάρχουν φίλοι ακόμα';

  @override
  String get friendsEmptyAllBody =>
      'Εκεί που πάμε, χρειαζόμαστε περισσότερους φίλους.';

  @override
  String get friendsEmptyPendingTitle => 'Δεν υπάρχουν αιτήματα σε αναμονή';

  @override
  String get friendsEmptyPendingBody =>
      'Τα εκκρεμή αιτήματα φιλίας εμφανίζονται εδώ.';

  @override
  String get friendsEmptyBlockedBody => 'Δεν έχετε μπλοκάρει κανέναν.';

  @override
  String get friendsOutgoingStatus => 'Εξερχόμενο αίτημα φιλίας';

  @override
  String get friendsBlockedStatus => 'Μπλοκαρισμένος';

  @override
  String get profileRemoveFriend => 'Κατάργηση φίλου';

  @override
  String get profileUnblockUser => 'Ξεμπλοκάρισμα χρήστη';

  @override
  String get profileAcceptFriendRequest => 'Αποδοχή αιτήματος φιλίας';

  @override
  String get profileCancelFriendRequest => 'Ακύρωση αιτήματος φιλίας';

  @override
  String get profileSendFriendRequest => 'Προσθήκη φίλου';

  @override
  String get accountOverflowMenu => 'Επιλογές λογαριασμού';

  @override
  String get navHome => 'Αρχική';

  @override
  String get navNotifications => 'Ειδοποιήσεις';

  @override
  String get navYou => 'Εσείς';

  @override
  String get guildFolderSettingsTitle => 'Ρυθμίσεις φακέλου';

  @override
  String get guildFolderNameLabel => 'Όνομα φακέλου';

  @override
  String get guildFolderColorLabel => 'Χρώμα φακέλου';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Εμφάνιση εικονιδίου όταν είναι συμπτυγμένο';

  @override
  String get guildFolderIconLabel => 'Εικονίδιο φακέλου';

  @override
  String get guildFolderDelete => 'Διαγραφή φακέλου';

  @override
  String get guildFolderIconFolder => 'Φάκελος';

  @override
  String get guildFolderIconStar => 'Αστέρι';

  @override
  String get guildFolderIconHeart => 'Καρδιά';

  @override
  String get guildFolderIconBookmark => 'Σελιδοδείκτης';

  @override
  String get guildFolderIconGameController => 'Χειριστήριο παιχνιδιών';

  @override
  String get guildFolderIconShield => 'Ασπίδα';

  @override
  String get guildFolderIconMusicNote => 'Μουσική νότα';

  @override
  String get guildFolderMarkAsRead => 'Σήμανση φακέλου ως αναγνωσμένου';

  @override
  String get guildBulkMuteCommunities => 'Σίγαση κοινοτήτων';

  @override
  String get guildBulkUnmuteCommunities => 'Κατάργηση σίγασης κοινοτήτων';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Ρυθμίσεις ειδοποιήσεων κοινότητας';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Ρυθμίσεις απορρήτου κοινότητας';

  @override
  String get guildBulkAllowEveryoneAndHere =>
      'Να επιτρέπονται οι αναφορές @everyone και @here';

  @override
  String get guildBulkAllowRoleMentions => 'Να επιτρέπονται οι αναφορές ρόλων';

  @override
  String get guildBulkEnableMobilePush =>
      'Ενεργοποίηση ειδοποιήσεων push σε κινητό';

  @override
  String get guildBulkDisableMobilePush =>
      'Απενεργοποίηση ειδοποιήσεων push σε κινητό';

  @override
  String get guildBulkAllowDirectMessages =>
      'Να επιτρέπονται τα απευθείας μηνύματα';

  @override
  String get guildBulkBlockDirectMessages => 'Αποκλεισμός απευθείας μηνυμάτων';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Να επιτρέπονται τα απευθείας μηνύματα από bot';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Αποκλεισμός απευθείας μηνυμάτων από bot';

  @override
  String get guildNavbarGroupDm => 'Ομαδική συνομιλία';

  @override
  String get guildNavbarCreateChannel => 'Δημιουργία καναλιού';

  @override
  String get guildNavbarChannelType => 'Τύπος καναλιού';

  @override
  String get guildNavbarTextChannel => 'Κανάλι κειμένου';

  @override
  String get guildNavbarTextChannelDescription =>
      'Αποστολή μηνυμάτων, εικόνων, GIF και emoji';

  @override
  String get guildNavbarVoiceChannel => 'Φωνητικό κανάλι';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Συνδεθείτε με φωνή, βίντεο και κοινή χρήση οθόνης';

  @override
  String get guildNavbarLinkChannel => 'Σύνδεση καναλιού';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Γρήγορη πρόσβαση σε εξωτερικό ιστότοπο ή πόρο';

  @override
  String get guildNavbarNameLabel => 'Όνομα';

  @override
  String get guildNavbarNewChannelHint => 'νέο-κανάλι';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Επιλογή τύπου καναλιού';

  @override
  String get guildNavbarPrivateChannel => 'Ιδιωτικό κανάλι';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Μόνο επιλεγμένα μέλη και ρόλοι θα μπορούν να δουν αυτό το κανάλι.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Προσθήκη μελών ή ρόλων';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Αναζήτηση μελών ή ρόλων';

  @override
  String get guildNavbarCreateCategory => 'Δημιουργία κατηγορίας';

  @override
  String get guildNavbarNewCategoryHint => 'Νέα κατηγορία';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Προσκαλέστε φίλους στο $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Οι παραλήπτες θα μεταφερθούν στο #$channelName';
  }

  @override
  String get guildNavbarSearchFriends => 'Αναζήτηση φίλων';

  @override
  String get guildNavbarNoFriendsYet => 'Δεν υπάρχουν φίλοι ακόμα';

  @override
  String get guildNavbarNoResults => 'Κανένα αποτέλεσμα';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Εναλλακτικά, στείλτε έναν σύνδεσμο πρόσκλησης σε έναν φίλο:';

  @override
  String get guildNavbarInviteLink => 'Σύνδεσμος πρόσκλησης';

  @override
  String get guildNavbarCopy => 'Αντιγραφή';

  @override
  String get guildNavbarCopied => 'Αντιγράφηκε!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Ο σύνδεσμος πρόσκλησής σας λήγει σε 7 ημέρες.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Αυτός ο σύνδεσμος πρόσκλησης δεν λήγει ποτέ.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Ο σύνδεσμος πρόσκλησής σας λήγει σε $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Επεξεργασία συνδέσμου πρόσκλησης';

  @override
  String get guildNavbarInviteLinkSettings => 'Ρυθμίσεις συνδέσμου πρόσκλησης';

  @override
  String get guildNavbarExpireAfter => 'Λήξη μετά από';

  @override
  String get guildNavbarMaxUses => 'Μέγιστος αριθμός χρήσεων';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Παραχώρηση προσωρινής συμμετοχής';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Τα μέλη θα αφαιρεθούν όταν αποσυνδεθούν, εκτός αν τους έχει ανατεθεί ρόλος';

  @override
  String get guildNavbarCreateNewLink => 'Δημιουργία νέου συνδέσμου';

  @override
  String get guildNavbarSent => 'Στάλθηκε';

  @override
  String get guildNavbarInvite => 'Πρόσκληση';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Αποχώρηση από την κοινότητα';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Είστε σίγουροι ότι θέλετε να αποχωρήσετε από αυτήν την κοινότητα; Δεν θα μπορείτε πλέον να βλέπετε μηνύματα.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Αποχώρηση από την κοινότητα';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Να διαγραφούν τα μηνύματά σας σε αυτήν την κοινότητα;';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Διαγράψτε οριστικά κάθε μήνυμα που έχετε στείλει εδώ, σε όλα τα κανάλια. Δεν μπορεί να αναιρεθεί.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Διαγραφή των μηνυμάτων μου';

  @override
  String get guildNavbarDeletedYourMessages => 'Διαγράφηκαν τα μηνύματά σας';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Δεν ήταν δυνατή η διαγραφή των μηνυμάτων σας';

  @override
  String get guildNavbarRemoveOverride => 'Κατάργηση παράκαμψης';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Σε σίγαση έως $formattedDate';
  }

  @override
  String get channelMutedHint => 'Σε σίγαση';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Προσβάσιμο μόνο από το προσωπικό του $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Οι προσκλήσεις έχουν τεθεί σε παύση σε αυτήν την κοινότητα';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Οι προσκλήσεις έχουν τεθεί σε παύση μετά από μια ύποπτη επιδρομή';

  @override
  String get guildNavbarDurationNever => 'ποτέ';

  @override
  String get guildNavbarDuration30Minutes => '30 λεπτά';

  @override
  String get guildNavbarDuration1Hour => '1 ώρα';

  @override
  String get guildNavbarDuration6Hours => '6 ώρες';

  @override
  String get guildNavbarDuration12Hours => '12 ώρες';

  @override
  String get guildNavbarDuration1Day => '1 ημέρα';

  @override
  String get guildNavbarDuration7Days => '7 ημέρες';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count δευτερόλεπτα';
  }

  @override
  String get guildNavbarNever => 'Ποτέ';

  @override
  String get guildNavbarNoLimit => 'Χωρίς όριο';

  @override
  String get guildNavbarOneUse => '1 χρήση';

  @override
  String guildNavbarUses(int count) {
    return '$count χρήσεις';
  }

  @override
  String get guildMenuMarkAsRead => 'Σήμανση ως αναγνωσμένου';

  @override
  String get guildMenuInviteMembers => 'Πρόσκληση μελών';

  @override
  String get guildMenuCommunitySettings => 'Ρυθμίσεις κοινότητας';

  @override
  String get guildMenuEditCommunityProfile => 'Επεξεργασία προφίλ κοινότητας';

  @override
  String get guildMenuUnmuteCommunity => 'Κατάργηση σίγασης κοινότητας';

  @override
  String get guildMenuMuteCommunity => 'Σίγαση κοινότητας';

  @override
  String get guildMenuHideMutedChannels => 'Απόκρυψη καναλιών σε σίγαση';

  @override
  String get guildMenuDebugCommunity => 'Εντοπισμός σφαλμάτων κοινότητας';

  @override
  String get guildMenuCopyCommunityId => 'Αντιγραφή αναγνωριστικού κοινότητας';

  @override
  String get guildMenuReportCommunity => 'Αναφορά κοινότητας';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Μέχρι $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Γενικά';

  @override
  String get guildMenuSettingsRoles => 'Ρόλοι & Δικαιώματα';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Αυτοκόλλητα';

  @override
  String get guildMenuSettingsSafetyModeration => 'Ασφάλεια & Εποπτεία';

  @override
  String get guildMenuSettingsActivityLog => 'Αρχείο δραστηριοτήτων';

  @override
  String get guildMenuSettingsWebhooks => 'Webhook';

  @override
  String get guildMenuSettingsDiscovery => 'Εξερεύνηση';

  @override
  String get guildMenuSettingsMembers => 'Μέλη';

  @override
  String get guildMenuSettingsInviteLinks => 'Προσκλήσεις';

  @override
  String get guildMenuSettingsBans => 'Αποκλεισμοί';

  @override
  String get guildMenuSettingsChannels => 'Κανάλια';

  @override
  String get guildSettingsNoPermission =>
      'Δεν έχετε άδεια να δείτε αυτήν την καρτέλα ρυθμίσεων.';

  @override
  String get guildSettingsOverviewIconTitle => 'Εικονίδιο';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Όνομα';

  @override
  String get guildSettingsOverviewNameHint => 'Η τέλεια κοινότητά μου';

  @override
  String get guildSettingsCreateRole => 'Δημιουργία ρόλου';

  @override
  String get guildSettingsRolesListTitle => 'Ρόλοι';

  @override
  String get guildSettingsRolesNewRole => 'Νέος ρόλος';

  @override
  String get guildSettingsRolesDeleteRole => 'Διαγραφή ρόλου';

  @override
  String get guildSettingsRolesBackToRoles => 'Επιστροφή στους ρόλους';

  @override
  String get guildSettingsBackToSettings => 'Επιστροφή στις ρυθμίσεις';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Επεξεργασία του \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Διαμόρφωση ρυθμίσεων και δικαιωμάτων ρόλου';

  @override
  String get guildSettingsRolesDisplaySection => 'Εμφάνιση';

  @override
  String get guildSettingsRolesRoleName => 'Όνομα ρόλου';

  @override
  String get guildSettingsRolesRoleColor => 'Χρώμα ρόλου';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Πληκτρολογήστε ένα χρώμα (δεκαεξαδικό, rgb(), hsl() ή όνομα) ή χρησιμοποιήστε τον επιλογέα.';

  @override
  String get guildSettingsRolesShowSeparately =>
      'Εμφάνιση αυτού του ρόλου ξεχωριστά';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Εμφανίζει τα μέλη με αυτόν τον ρόλο σε δική τους ενότητα στη λίστα μελών.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Να επιτρέπονται οι αναφορές για αυτόν τον ρόλο';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Τα μέλη με την άδεια \"$permission\" μπορούν πάντα να κάνουν αναφορά σε ρόλους, ανεξάρτητα από αυτήν τη ρύθμιση.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Εικονίδιο ρόλου';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Ανεβάστε μια εικόνα ή επιλέξτε ένα emoji. Δίπλα στο όνομα κάθε μέλους εμφανίζεται το εικονίδιο του υψηλότερου ρόλου του που έχει εικονίδιο.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Τουλάχιστον $minimumSize, έως $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Ανέβασμα εικονιδίου ρόλου';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Τρέχον εικονίδιο ρόλου, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Τρέχον εικονίδιο ρόλου, εικόνα που ανέβηκε';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Επιλογή emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Ανέβασμα εικόνας';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Αφαίρεση εικονιδίου';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Τα κινούμενα εικονίδια δεν υποστηρίζονται. Χρησιμοποιήστε μια στατική εικόνα.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Αυτός ο τύπος αρχείου δεν υποστηρίζεται. Οι υποστηριζόμενοι τύποι είναι $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Δεν ήταν δυνατή η φόρτωση αυτής της εικόνας. Δοκιμάστε άλλη.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Έτσι εμφανίζονται τα μηνύματα';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Εικονίδιο ρόλου, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Περικοπή εικονιδίου ρόλου';

  @override
  String get roleIconCropSave => 'Αποθήκευση εικονιδίου';

  @override
  String get roleIconCropSkip => 'Παράλειψη περικοπής';

  @override
  String get roleIconCropFailed =>
      'Αποτυχία περικοπής εικονιδίου. Δοκιμάστε ξανά.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Σύρετε για να αλλάξετε τη θέση του εικονιδίου του ρόλου και χρησιμοποιήστε τον τροχό κύλισης ή τσιμπήστε για μεγέθυνση. Το προτεινόμενο ελάχιστο μέγεθος είναι $minimumWidth×$minimumHeight pixel.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Χρησιμοποιήστε αυτό το κουμπί για γρήγορη εκκαθάριση όλων των δικαιωμάτων.';

  @override
  String get guildSettingsRolesClearPermissions => 'Εκκαθάριση δικαιωμάτων';

  @override
  String get guildSettingsRolesPermissionsSection => 'Δικαιώματα';

  @override
  String get guildSettingsRolesSearchPermissions => 'Αναζήτηση δικαιωμάτων';

  @override
  String get guildSettingsRolesDenseLayout => 'Συμπαγής διάταξη';

  @override
  String get guildSettingsRolesComfyLayout => 'Άνετη διάταξη';

  @override
  String get guildSettingsRolesSingleColumn => 'Μία στήλη';

  @override
  String get guildSettingsRolesTwoColumns => 'Δύο στήλες';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Δεν βρέθηκαν δικαιώματα';

  @override
  String get guildSettingsRolesHoistOrder => 'Σειρά εμφάνισης';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Επαναφορά στην προεπιλογή';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Σύρετε τους ρόλους για να προσαρμόσετε τη σειρά εμφάνισής τους στη λίστα μελών.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Δεν υπάρχουν ρόλοι που να εμφανίζονται ξεχωριστά. Ενεργοποιήστε την επιλογή \"Εμφάνιση αυτού του ρόλου ξεχωριστά\" σε έναν ρόλο για να τον δείτε εδώ.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Χρειάζεσαι την άδεια \"$permission\" για να επεξεργαστείς αυτές τις άδειες';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Δεν μπορείτε να επεξεργαστείτε ρόλο που βρίσκεται στο ίδιο ή σε ανώτερο επίπεδο από τον υψηλότερο ρόλο σας';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Δεν μπορείτε να εκχωρήσετε δικαίωμα που δεν έχετε';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Δεν μπορείς να αφαιρέσεις αυτήν την άδεια, γιατί θα την αφαιρούσες και από τον εαυτό σου';

  @override
  String get guildSettingsRolesUpdatedSuccess =>
      'Οι ρόλοι ενημερώθηκαν με επιτυχία';

  @override
  String get guildSettingsRolesCreatedSuccess =>
      'Ο ρόλος δημιουργήθηκε με επιτυχία';

  @override
  String get guildSettingsRolesDeletedSuccess =>
      'Ο ρόλος διαγράφηκε με επιτυχία';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Η σειρά εμφάνισης επαναφέρθηκε στην προεπιλογή';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Απαιτείται όνομα ρόλου';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Δώστε ένα όνομα στον ρόλο πριν την αποθήκευση.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Δεν ήταν δυνατή η δημιουργία ρόλου';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Δεν ήταν δυνατή η ενημέρωση των ρόλων';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Δεν ήταν δυνατή η διαγραφή του ρόλου';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return 'Το \"$name\" δεν θα διαγραφόταν. Δοκιμάστε ξανά.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Δεν ήταν δυνατή η επαναφορά της σειράς εμφάνισης';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Δοκιμάστε ξανά σε λίγο.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Είστε σίγουροι ότι θέλετε να διαγράψετε τον ρόλο $name; Οποιαδήποτε μέλη με αυτόν τον ρόλο δεν θα τον έχουν πλέον.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Σε όλη την κοινότητα';

  @override
  String get permissionCategoryMessagesMedia => 'Μηνύματα και πολυμέσα';

  @override
  String get permissionCategoryModeration => 'Συντονισμός';

  @override
  String get permissionCategoryChannelAccess => 'Πρόσβαση σε κανάλι';

  @override
  String get permissionCategoryChannelManagement => 'Διαχείριση καναλιών';

  @override
  String get permissionCategoryAudioVideo => 'Ήχος και βίντεο';

  @override
  String get permissionAdministrator => 'Διαχειριστής';

  @override
  String get permissionAdministratorDescription =>
      'Παρέχει όλα τα δικαιώματα και παρακάμπτει τους περιορισμούς καναλιών. Εξαιρετικά ευαίσθητο.';

  @override
  String get permissionViewActivityLog =>
      'Προβολή αρχείου καταγραφής δραστηριότητας';

  @override
  String get permissionViewActivityLogDescription =>
      'Ανάγνωση του αρχείου καταγραφής δραστηριότητας της κοινότητας με τις αλλαγές και τις ενέργειες συντονισμού.';

  @override
  String get permissionManageCommunity => 'Διαχείριση κοινότητας';

  @override
  String get permissionManageCommunityDescription =>
      'Επεξεργασία γενικών ρυθμίσεων, όπως όνομα, περιγραφή και εικονίδιο.';

  @override
  String get permissionManageRoles => 'Διαχείριση ρόλων';

  @override
  String get permissionManageRolesDescription =>
      'Δημιουργία, επεξεργασία ή διαγραφή ρόλων κάτω από τον υψηλότερο ρόλο σας. Επιτρέπει επίσης την επεξεργασία των παρακάμψεων δικαιωμάτων καναλιού.';

  @override
  String get permissionManageChannels => 'Διαχείριση καναλιών';

  @override
  String get permissionManageChannel => 'Διαχείριση καναλιού';

  @override
  String get permissionManageChannelDescription =>
      'Μετονομασία και επεξεργασία των ρυθμίσεων αυτού του καναλιού.';

  @override
  String get permissionManagePermissions => 'Διαχείριση δικαιωμάτων';

  @override
  String get permissionManagePermissionsDescription =>
      'Επεξεργασία παρακάμψεων για ρόλους και μέλη σε αυτό το κανάλι.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Δημιουργία, επεξεργασία ή διαγραφή webhooks για αυτό το κανάλι.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Δείτε τη λίστα μελών για αυτό το κανάλι.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Διαχείριση συνδέσμων πρόσκλησης για αυτό το κανάλι.';

  @override
  String get permissionOverwriteDeny => 'Άρνηση';

  @override
  String get permissionOverwriteInherit => 'Ουδέτερο (κληρονομείται)';

  @override
  String get permissionOverwriteAllow => 'Έγκριση';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Χρησιμοποιήστε αυτά τα κουμπιά για να ορίσετε γρήγορα όλα τα δικαιώματα.';

  @override
  String get permissionManageChannelsDescription =>
      'Δημιουργία, επεξεργασία ή διαγραφή καναλιών και κατηγοριών.';

  @override
  String get permissionKickMembers => 'Αποβολή μελών';

  @override
  String get permissionBanMembers => 'Αποκλεισμός μελών';

  @override
  String get permissionCreateInviteLinks => 'Δημιουργία συνδέσμων πρόσκλησης';

  @override
  String get permissionChangeOwnNickname => 'Αλλαγή προσωπικού ψευδώνυμου';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Ενημέρωση του δικού σας ψευδωνύμου.';

  @override
  String get permissionManageNicknames => 'Διαχείριση ψευδωνύμων';

  @override
  String get permissionManageNicknamesDescription =>
      'Αλλαγή ψευδώνυμων άλλων μελών.';

  @override
  String get permissionCreateEmojiStickers =>
      'Δημιουργία emoji και αυτοκόλλητων';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Ανέβασμα νέων emoji και αυτοκόλλητων και διαχείριση των δικών σας δημιουργιών.';

  @override
  String get permissionManageEmojiStickers =>
      'Διαχείριση emoji και αυτοκόλλητων';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Επεξεργασία ή διαγραφή emoji και αυτοκόλλητων που δημιουργήθηκαν από άλλα μέλη.';

  @override
  String get permissionManageWebhooks => 'Διαχείριση webhooks';

  @override
  String get permissionManageWebhooksDescription =>
      'Δημιουργία, επεξεργασία ή διαγραφή webhooks.';

  @override
  String get permissionSendMessages => 'Αποστολή μηνυμάτων';

  @override
  String get permissionSendTtsMessages =>
      'Αποστολή μηνυμάτων κειμένου σε ομιλία';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Αποστολή μηνυμάτων κειμένου σε ομιλία.';

  @override
  String get permissionManageMessages => 'Διαχείριση μηνυμάτων';

  @override
  String get permissionManageMessagesDescription =>
      'Διαγραφή μηνυμάτων άλλων μελών. Το καρφίτσωμα ελέγχεται ξεχωριστά.';

  @override
  String get permissionPinMessages => 'Καρφίτσωμα μηνυμάτων';

  @override
  String get permissionEmbedLinks => 'Ενσωμάτωση συνδέσμων';

  @override
  String get permissionAttachFiles => 'Επισύναψη αρχείων';

  @override
  String get permissionMentionEveryone =>
      'Χρησιμοποιήστε @everyone/@here και @ρόλο';

  @override
  String get permissionMentionEveryoneDescription =>
      'Αναφορά σε όλους ή σε οποιονδήποτε ρόλο (ακόμα κι αν δεν επιτρέπονται οι αναφορές για αυτόν τον ρόλο).';

  @override
  String get permissionUseExternalEmoji => 'Χρήση εξωτερικών emoji';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Χρησιμοποιήστε emoji από άλλες κοινότητες.';

  @override
  String get permissionUseExternalStickers => 'Χρήση εξωτερικών αυτοκόλλητων';

  @override
  String get permissionAddReactions => 'Προσθήκη αντιδράσεων';

  @override
  String get permissionAddReactionsDescription =>
      'Προσθήκη νέων αντιδράσεων στα μηνύματα.';

  @override
  String get permissionBypassSlowmode => 'Παράκαμψη αργής λειτουργίας';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Παράβλεψη ορίων ρυθμού μηνυμάτων ανά κανάλι.';

  @override
  String get permissionTimeOutMembers => 'Προσωρινός περιορισμός μελών';

  @override
  String get permissionTimeOutMembersDescription =>
      'Αποτροπή των μελών από την αποστολή μηνυμάτων, την αντίδραση και τη συμμετοχή σε φωνητική συνομιλία για συγκεκριμένο χρονικό διάστημα.';

  @override
  String get permissionViewChannel => 'Προβολή καναλιού';

  @override
  String get permissionViewChannelMembers => 'Προβολή μελών καναλιού';

  @override
  String get permissionViewChannelMembersDescription =>
      'Δείτε τη λίστα μελών για κανάλια σε αυτήν την κοινότητα.';

  @override
  String get permissionConnect => 'Σύνδεση';

  @override
  String get permissionSpeak => 'Ομιλία';

  @override
  String get permissionStreamVideo => 'Μετάδοση βίντεο';

  @override
  String get permissionUseVoiceActivity => 'Χρήση φωνητικής δραστηριότητας';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Χωρίς αυτό το δικαίωμα, απαιτείται η λειτουργία push-to-talk.';

  @override
  String get permissionPrioritySpeaker => 'Ομιλητής προτεραιότητας';

  @override
  String get permissionMuteMembers => 'Σίγαση μελών';

  @override
  String get permissionDeafenMembers => 'Σίγαση ήχου μελών';

  @override
  String get permissionMoveMembers => 'Μετακίνηση μελών';

  @override
  String get permissionMoveMembersDescription =>
      'Σύρε μέλη μεταξύ καναλιών στα οποία μπορούν να έχουν πρόσβαση.';

  @override
  String get permissionSetVoiceRegion => 'Ορισμός περιοχής φωνής';

  @override
  String get permissionManageThreads => 'Διαχείριση νημάτων';

  @override
  String get permissionManageThreadsDescription =>
      'Μετονομασία, αρχειοθέτηση, κλείδωμα και διαγραφή νημάτων, ορισμός της αργής λειτουργίας τους και προβολή ιδιωτικών νημάτων.';

  @override
  String get permissionCreatePublicThreads => 'Δημιουργία δημόσιων νημάτων';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Δημιουργία νημάτων που βλέπουν όλοι όσοι έχουν πρόσβαση στο κανάλι.';

  @override
  String get permissionCreatePrivateThreads => 'Δημιουργία ιδιωτικών νημάτων';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Δημιουργία νημάτων μόνο με πρόσκληση.';

  @override
  String get permissionSendMessagesInThreads => 'Αποστολή μηνυμάτων σε νήματα';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Αποστολή μηνυμάτων σε νήματα και αναρτήσεις φόρουμ.';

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
  String get threadErrorArchived => 'Αυτό το νήμα είναι αρχειοθετημένο.';

  @override
  String get threadErrorLocked =>
      'Αυτό το νήμα είναι κλειδωμένο. Μόνο οι συντονιστές μπορούν να δημοσιεύσουν σε αυτό ή να το ανοίξουν ξανά.';

  @override
  String get threadErrorAlreadyCreated =>
      'Υπάρχει ήδη νήμα για αυτό το μήνυμα.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Αυτή η κοινότητα έχει φτάσει το όριο ενεργών νημάτων.';

  @override
  String get threadErrorMaxMembers =>
      'Αυτό το νήμα έχει φτάσει το όριο μελών του.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Μόνο μία ανάρτηση μπορεί να καρφιτσωθεί σε αυτό το φόρουμ.';

  @override
  String get threadErrorMaxForumTags =>
      'Ένα φόρουμ μπορεί να έχει έως 20 ετικέτες.';

  @override
  String get threadErrorTagNamesUnique =>
      'Τα ονόματα των ετικετών πρέπει να είναι μοναδικά.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Προσθέστε μια ετικέτα που μπορούν να χρησιμοποιούν όλοι πριν κάνετε τις ετικέτες υποχρεωτικές.';

  @override
  String get threadErrorTagRequired =>
      'Επιλέξτε τουλάχιστον μία ετικέτα για αυτήν την ανάρτηση.';

  @override
  String get threadErrorUnknownTag =>
      'Μία από τις επιλεγμένες ετικέτες δεν υπάρχει πλέον.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Αυτές οι ρυθμίσεις ειδοποιήσεων δεν είναι έγκυρες για νήμα.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Οι αναρτήσεις ευρετηριοποιούνται ακόμα. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get threadErrorInvalidChannelType =>
      'Αυτή η ενέργεια δεν είναι διαθέσιμη σε αυτό το κανάλι.';

  @override
  String get threadCreate => 'Δημιουργία νήματος';

  @override
  String get threadName => 'Όνομα νήματος';

  @override
  String get threadNameRequired => 'Δώστε ένα όνομα στο νήμα.';

  @override
  String get threadNewThreadPlaceholder => 'Νέο νήμα';

  @override
  String get threadPrivate => 'Ιδιωτικό νήμα';

  @override
  String get threadPrivateDescription =>
      'Μόνο τα άτομα που προσκαλείτε και οι συντονιστές μπορούν να δουν αυτό το νήμα.';

  @override
  String get threadStarterMessage => 'Μήνυμα';

  @override
  String get threadStarterMessagePlaceholder =>
      'Πληκτρολογήστε ένα μήνυμα για να ξεκινήσετε τη συζήτηση!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Μπορείτε να ξεκινήσετε άλλο νήμα σε $seconds δευτερόλεπτα.',
      one: 'Μπορείτε να ξεκινήσετε άλλο νήμα σε $seconds δευτερόλεπτο.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Δεν ήταν δυνατή η δημιουργία του νήματος: $detail';
  }

  @override
  String get threadBrowserTitle => 'Νήματα';

  @override
  String get threadBrowserActive => 'Ενεργά';

  @override
  String get threadBrowserArchived => 'Κλειστά';

  @override
  String get threadBrowserJoined => 'Συμμετέχετε';

  @override
  String get threadBrowserOtherActive => 'Άλλα ενεργά νήματα';

  @override
  String get threadBrowserPublic => 'Δημόσια νήματα';

  @override
  String get threadBrowserPrivate => 'Ιδιωτικά νήματα';

  @override
  String get threadBrowserEmpty =>
      'Δεν υπάρχουν νήματα. Μείνετε συγκεντρωμένοι σε μια συζήτηση με ένα νήμα, ένα προσωρινό κανάλι κειμένου.';

  @override
  String get threadBrowserArchivedEmpty => 'Δεν υπάρχουν κλειστά νήματα.';

  @override
  String get threadBrowserLoadMore => 'Φόρτωση περισσότερων';

  @override
  String get threadBrowserSearch => 'Αναζήτηση νημάτων';

  @override
  String get threadBrowserSearchEmpty => 'Δεν βρέθηκαν νήματα';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Δοκιμάστε ένα διαφορετικό όνομα ή ελέγξτε την άλλη καρτέλα.';

  @override
  String get threadBrowserSearchFailed =>
      'Δεν ήταν δυνατή η αναζήτηση στα νήματα. Δοκιμάστε ξανά αργότερα.';

  @override
  String get threadBrowserSearchIndexing =>
      'Η αναζήτηση ετοιμάζεται για αυτήν την κοινότητα. Θα προσπαθήσουμε ξανά σύντομα...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count μηνύματα',
      one: '$count μήνυμα',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Ορισμένοι ρόλοι που αναφέρθηκαν δεν προστέθηκαν σε αυτό το νήμα.';

  @override
  String get threadMembers => 'Μέλη νήματος';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count μέλη',
      one: '$count μέλος',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty =>
      'Κανείς δεν έχει μπει ακόμα σε αυτό το νήμα.';

  @override
  String threadRemoveMember(String name) {
    return 'Αφαίρεση του/της $name από το νήμα';
  }

  @override
  String get threadJoin => 'Συμμετοχή στο νήμα';

  @override
  String get threadLeave => 'Έξοδος από νήμα';

  @override
  String get threadJoinNotice =>
      'Συμμετάσχετε σε αυτό το νήμα για να το παρακολουθείτε στη λίστα καναλιών σας και να λαμβάνετε ειδοποιήσεις.';

  @override
  String get threadArchivedNotice =>
      'Αυτό το νήμα έχει κλείσει. Η αποστολή μηνύματος θα το ανοίξει ξανά.';

  @override
  String get threadLockedNotice =>
      'Αυτό το νήμα είναι κλειδωμένο. Μόνο οι συντονιστές μπορούν να στέλνουν μηνύματα.';

  @override
  String get threadArchive => 'Κλείσιμο νήματος';

  @override
  String get threadUnarchive => 'Άνοιγμα νήματος ξανά';

  @override
  String get threadLock => 'Κλείδωμα νήματος';

  @override
  String get threadUnlock => 'Ξεκλείδωμα νήματος';

  @override
  String get threadDelete => 'Διαγραφή νήματος';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Είστε σίγουροι ότι θέλετε να διαγράψετε το $threadName; Αυτή η ενέργεια δεν μπορεί να αναιρεθεί.';
  }

  @override
  String get threadDeleted => 'Το νήμα διαγράφηκε';

  @override
  String get threadMarkAsRead => 'Σήμανση ως αναγνωσμένου';

  @override
  String get threadMute => 'Σίγαση νήματος';

  @override
  String get threadUnmute => 'Κατάργηση σίγασης νήματος';

  @override
  String get threadMuted => 'Το νήμα τέθηκε σε σίγαση';

  @override
  String get threadUnmuted => 'Η σίγαση του νήματος καταργήθηκε';

  @override
  String get threadNotificationSettings => 'Ρυθμίσεις ειδοποιήσεων';

  @override
  String get threadNotificationParentDefault => 'Χρήση προεπιλογής καναλιού';

  @override
  String get threadCopyLink => 'Αντιγραφή συνδέσμου';

  @override
  String get threadCopyId => 'Αντιγραφή αναγνωριστικού νήματος';

  @override
  String get threadMoreOptions => 'Περισσότερες επιλογές';

  @override
  String get threadSettings => 'Ρυθμίσεις νήματος';

  @override
  String get threadSettingsSaved => 'Οι ρυθμίσεις του νήματος αποθηκεύτηκαν';

  @override
  String get threadAutoArchive => 'Απόκρυψη μετά από αδράνεια';

  @override
  String get threadAutoArchiveDescription =>
      'Το νήμα παύει να εμφανίζεται στη λίστα καναλιών μετά από αυτό το διάστημα αδράνειας.';

  @override
  String get threadDefaultAutoArchive =>
      'Προεπιλεγμένη απόκρυψη μετά από αδράνεια';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Τα νέα νήματα παύουν να εμφανίζονται στη λίστα καναλιών μετά από αυτό το διάστημα αδράνειας.';

  @override
  String get threadDefaultSlowmode => 'Προεπιλεγμένη αργή λειτουργία νήματος';

  @override
  String get threadAutoArchiveOneHour => '1 ώρα';

  @override
  String get threadAutoArchiveOneDay => '24 ώρες';

  @override
  String get threadAutoArchiveThreeDays => '3 ημέρες';

  @override
  String get threadAutoArchiveOneWeek => '1 εβδομάδα';

  @override
  String get threadInvitable => 'Να επιτρέπεται σε όλους να προσκαλούν';

  @override
  String get threadInvitableDescription =>
      'Τα μέλη αυτού του ιδιωτικού νήματος μπορούν να προσθέτουν άλλα άτομα.';

  @override
  String threadStartedBy(String name) {
    return 'Το ξεκίνησε ο/η $name';
  }

  @override
  String get threadStarterDeleted => 'Το αρχικό μήνυμα διαγράφηκε.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return 'Ο/Η $username ξεκίνησε ένα νήμα: $threadLink. Δείτε $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'όλα τα νήματα';

  @override
  String get systemThreadCreatedThreadFallback => 'ένα νήμα';

  @override
  String systemPreviewThreadCreated(String username) {
    return 'Ο/Η $username ξεκίνησε ένα νήμα.';
  }

  @override
  String get guildSettingsEmojiEmpty =>
      'Δεν υπάρχουν ακόμη προσαρμοσμένα emoji.';

  @override
  String get guildSettingsStickersEmpty =>
      'Δεν υπάρχουν ακόμη προσαρμοσμένα αυτοκόλλητα.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Επαλήθευση μέλους';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Επιλέξτε τι πρέπει να έχουν τα μέλη πριν δημοσιεύσουν ή στείλουν DM σε μέλη της κοινότητας.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Τα μέλη με ρόλους μπορούν να παρακάμψουν αυτούς τους ελέγχους. Για δημόσιους χώρους, συνιστούμε την ενεργοποίηση της επαλήθευσης.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Οι κοινότητες που εμφανίζονται στην Εξερεύνηση χρειάζονται τουλάχιστον επαληθευμένο email. Δεν μπορείτε να επιλέξετε «Καμία» όσο η κοινότητά σας εμφανίζεται στην Εξερεύνηση.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Περιεχόμενο για ενήλικες και προειδοποιήσεις περιεχομένου';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Ρυθμίστε την επισήμανση ώριμου περιεχομένου και τις προαιρετικές προειδοποιήσεις περιεχομένου για τα μέλη.';

  @override
  String get guildSettingsModerationMatureToggle => 'Περιεχόμενο για ενήλικες';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Σημειώστε αυτήν την κοινότητα ως περιέχουσα ώριμο περιεχόμενο.';

  @override
  String get guildSettingsVerificationNone => 'Καμία';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Δεν απαιτείται επαλήθευση.';

  @override
  String get guildSettingsVerificationLow => 'Χαμηλό';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Απαιτείται επαληθευμένη διεύθυνση email.';

  @override
  String get guildSettingsVerificationMedium => 'Μέτριο';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Απαιτεί μια επαληθευμένη διεύθυνση email και έναν λογαριασμό που είναι τουλάχιστον 5 λεπτών.';

  @override
  String get guildSettingsVerificationHigh => 'Υψηλό';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Απαιτούνται όλα όσα και στο επίπεδο \"Μέτρια\", καθώς και συμμετοχή στην κοινότητα για τουλάχιστον 10 λεπτά.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Παρακολούθηση των ενεργειών των συντονιστών σε όλη την κοινότητα.';

  @override
  String get guildSettingsAuditLogEmpty =>
      'Δεν υπάρχουν ακόμα αρχεία καταγραφής';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Εδώ θα εμφανίζονται οι ενέργειες συντονισμού και οι αλλαγές στην κοινότητα.';

  @override
  String get guildSettingsAuditLogFilterFailed =>
      'Couldn\'t load that filter. Choose it again to retry.';

  @override
  String get guildSettingsAuditLogLoadMoreFailed =>
      'Couldn\'t load older entries.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Όλοι οι χρήστες';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Όλες οι ενέργειες';

  @override
  String get guildSettingsAuditLogNoReason => 'Δεν δόθηκε αιτιολογία.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Άγνωστος χρήστης';

  @override
  String get guildSettingsAuditLogReason => 'Λόγος';

  @override
  String get guildSettingsAuditLogSomeone => 'κάποιος';

  @override
  String get guildSettingsAuditLogSomething => 'κάτι';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'άγνωστη οντότητα';

  @override
  String get guildSettingsAuditLogNothing => 'τίποτα';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Άγνωστος στόχος';

  @override
  String get auditLogActionGuildUpdate => 'Η κοινότητα ενημερώθηκε';

  @override
  String get auditLogActionChannelCreate => 'Το κανάλι δημιουργήθηκε';

  @override
  String get auditLogActionChannelUpdate => 'Το κανάλι ενημερώθηκε';

  @override
  String get auditLogActionChannelDelete => 'Το κανάλι διαγράφηκε';

  @override
  String get auditLogActionThreadCreate => 'Το νήμα δημιουργήθηκε';

  @override
  String get auditLogActionThreadUpdate => 'Το νήμα ενημερώθηκε';

  @override
  String get auditLogActionThreadDelete => 'Το νήμα διαγράφηκε';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Προστέθηκε παράκαμψη καναλιού';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Η παράκαμψη καναλιού ενημερώθηκε';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Η παράκαμψη καναλιού αφαιρέθηκε';

  @override
  String get auditLogActionMemberKick => 'Το μέλος αποβλήθηκε';

  @override
  String get auditLogActionMemberPrune => 'Τα μέλη αφαιρέθηκαν';

  @override
  String get auditLogActionMemberBanAdd => 'Το μέλος αποκλείστηκε';

  @override
  String get auditLogActionMemberBanRemove =>
      'Ο αποκλεισμός του μέλους καταργήθηκε';

  @override
  String get auditLogActionMemberUpdate => 'Το μέλος ενημερώθηκε';

  @override
  String get auditLogActionMemberRoleUpdate =>
      'Οι ρόλοι του μέλους ενημερώθηκαν';

  @override
  String get auditLogActionMemberMove => 'Το μέλος μετακινήθηκε';

  @override
  String get auditLogActionMemberDisconnect => 'Το μέλος αποσυνδέθηκε';

  @override
  String get auditLogActionBotAdd => 'Προστέθηκε bot';

  @override
  String get auditLogActionRoleCreate => 'Ο ρόλος δημιουργήθηκε';

  @override
  String get auditLogActionRoleUpdate => 'Ο ρόλος ενημερώθηκε';

  @override
  String get auditLogActionRoleDelete => 'Ο ρόλος διαγράφηκε';

  @override
  String get auditLogActionInviteCreate => 'Η πρόσκληση δημιουργήθηκε';

  @override
  String get auditLogActionInviteUpdate => 'Πρόσκληση ενημερώθηκε';

  @override
  String get auditLogActionInviteDelete => 'Η πρόσκληση διαγράφηκε';

  @override
  String get auditLogActionWebhookCreate => 'Το webhook δημιουργήθηκε';

  @override
  String get auditLogActionWebhookUpdate => 'Το webhook ενημερώθηκε';

  @override
  String get auditLogActionWebhookDelete => 'Το webhook διαγράφηκε';

  @override
  String get auditLogActionEmojiCreate => 'Δημιουργήθηκε emoji';

  @override
  String get auditLogActionEmojiUpdate => 'Το emoji ενημερώθηκε';

  @override
  String get auditLogActionEmojiDelete => 'Το emoji διαγράφηκε';

  @override
  String get auditLogActionStickerCreate => 'Το αυτοκόλλητο δημιουργήθηκε';

  @override
  String get auditLogActionStickerUpdate => 'Το αυτοκόλλητο ενημερώθηκε';

  @override
  String get auditLogActionStickerDelete => 'Το αυτοκόλλητο διαγράφηκε';

  @override
  String get auditLogActionMessageDelete => 'Το μήνυμα διαγράφηκε';

  @override
  String get auditLogActionMessageBulkDelete => 'Τα μηνύματα διαγράφηκαν';

  @override
  String get auditLogActionMessagePin => 'Το μήνυμα καρφιτσώθηκε';

  @override
  String get auditLogActionMessageUnpin => 'Το μήνυμα αποκαρφιτσώθηκε';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return 'Ο/Η $actor ενημέρωσε τις ρυθμίσεις της κοινότητας.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return 'Ο/Η $actor δημιούργησε το κανάλι $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return 'Ο/Η $actor ενημέρωσε το κανάλι $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return 'Ο/Η $actor διέγραψε το κανάλι $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return 'Ο/Η $actor ξεκίνησε το νήμα $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return 'Ο/Η $actor ενημέρωσε το νήμα $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return 'Ο/Η $actor διέγραψε το νήμα $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return 'Ο/Η $actor πρόσθεσε δικαιώματα καναλιού για τον/την $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return 'Ο/Η $actor πρόσθεσε δικαιώματα καναλιού για τον/την $target στο κανάλι $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return 'Ο/Η $actor ενημέρωσε τα δικαιώματα καναλιού για τον/την $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return 'Ο/Η $actor ενημέρωσε τα δικαιώματα καναλιού για τον/την $target στο κανάλι $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor αφαίρεσε δικαιώματα καναλιού για τον/την $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor αφαίρεσε δικαιώματα καναλιού για τον/την $target στο κανάλι $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor έκανε kick στον/στην $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor έκανε ban στον/στην $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor έκανε unban στον/στην $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor ενημέρωσε τον/την $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor ενημέρωσε τους ρόλους για τον/την $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor αφαίρεσε ανενεργά μέλη.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor αφαίρεσε μέλη ανενεργά για $days ημέρες.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor μετέφερε τον/την $target σε άλλο φωνητικό κανάλι.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor μετέφερε τον/την $target στο κανάλι $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor αποσύνδεσε τον/την $target από τη φωνή.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor πρόσθεσε το bot $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor δημιούργησε τον ρόλο $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor ενημέρωσε τον ρόλο $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor διέγραψε τον ρόλο $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor δημιούργησε την πρόσκληση $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor δημιούργησε την πρόσκληση $target για το κανάλι $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor ενημέρωσε την πρόσκληση $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor ενημέρωσε την πρόσκληση $target για το κανάλι $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor διέγραψε την πρόσκληση $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor διέγραψε την πρόσκληση $target για το κανάλι $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor δημιούργησε το webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor ενημέρωσε το webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor διέγραψε το webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor πρόσθεσε το emoji $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor ενημέρωσε το emoji $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor διέγραψε το emoji $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor πρόσθεσε το αυτοκόλλητο $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor ενημέρωσε το αυτοκόλλητο $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor διέγραψε το αυτοκόλλητο $target.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor διέγραψε ένα μήνυμα.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor διέγραψε ένα μήνυμα στο $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor διέγραψε πολλά μηνύματα.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor διέγραψε $count μηνύματα.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor διέγραψε πολλά μηνύματα στο $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor διέγραψε $count μηνύματα στο $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor καρφίτσωσε ένα μήνυμα.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor καρφίτσωσε ένα μήνυμα στο $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor αφαίρεσε ένα καρφιτσωμένο μήνυμα.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor αφαίρεσε ένα καρφιτσωμένο μήνυμα από το $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor πραγματοποίησε ενέργεια ελέγχου στο $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Ενημερώθηκε το $field από $oldValue σε $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Ορίστηκε το $field σε $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Καθαρίστηκε το $field (ήταν $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Ενημερώθηκε το $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Μετονομάστηκε η κοινότητα σε $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Ενημερώθηκε το εικονίδιο της κοινότητας.';

  @override
  String get auditLogChangePausedInvites => 'Έθεσε σε παύση τις προσκλήσεις.';

  @override
  String get auditLogChangeResumedInvites => 'Συνέχισε τις προσκλήσεις.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Ενεργοποίησε το αποσπασμένο banner.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Απενεργοποίησε το αποσπασμένο banner.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Επέτρεψε ευέλικτα ονόματα καναλιών κειμένου.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Σταμάτησε να επιτρέπει ευέλικτα ονόματα καναλιών κειμένου.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Απέκρυψε το στέμμα του ιδιοκτήτη της κοινότητας.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Σταμάτησε να αποκρύπτει το στέμμα του ιδιοκτήτη της κοινότητας.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Επέτρεψε σε άλλους να αντιγράφουν τα emoji αυτής της κοινότητας.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Σταμάτησε να επιτρέπει σε άλλους να αντιγράφουν τα emoji αυτής της κοινότητας.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Επέτρεψε σε άλλους να αντιγράφουν τα αυτοκόλλητα αυτής της κοινότητας.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Σταμάτησε να επιτρέπει σε άλλους να αντιγράφουν τα αυτοκόλλητα αυτής της κοινότητας.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Μετονομάστηκε το κανάλι σε $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Καθαρίστηκε το θέμα.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Ενημερώθηκε το θέμα σε $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Ενεργοποιήθηκε το περιεχόμενο για ενηλίκους.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Απενεργοποιήθηκε το περιεχόμενο για ενηλίκους.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Ορίστηκε το ψευδώνυμο σε $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Αφαιρέθηκε το ψευδώνυμο $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Το μέλος τέθηκε σε σίγαση.';

  @override
  String get auditLogChangeUnmutedMember =>
      'Το μέλος δεν βρίσκεται πλέον σε σίγαση.';

  @override
  String get auditLogChangeDeafenedMember => 'Το μέλος κωφώθηκε.';

  @override
  String get auditLogChangeUndeafenedMember => 'Το μέλος δεν κωφώνεται πλέον.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Προστέθηκαν οι ρόλοι $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Αφαιρέθηκαν οι ρόλοι $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Ορίστηκε το εικονίδιο του ρόλου σε $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Άλλαξε το εικονίδιο του ρόλου από $oldEmoji σε $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved =>
      'Αφαιρέθηκε το εικονίδιο του ρόλου';

  @override
  String get auditLogChangeRoleIconSet =>
      'Ορίστηκε προσαρμοσμένο εικονίδιο για τον ρόλο';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Άλλαξε το προσαρμοσμένο εικονίδιο του ρόλου';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Αφαιρέθηκε το προσαρμοσμένο εικονίδιο του ρόλου';

  @override
  String auditLogOptionChannel(String value) {
    return 'Κανάλι: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Μήνυμα: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Προσκλήθηκε από $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Διαγράφηκαν $count μηνύματα.',
      one: 'Διαγράφηκε $count μήνυμα.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Αφαιρέθηκαν $count μέλη.',
      one: 'Αφαιρέθηκε $count μέλος.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Αυτή η πρόσκληση δεν λήγει ποτέ.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Παρέχει προσωρινή ιδιότητα μέλους.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Παρέχει μόνιμη ιδιότητα μέλους.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Δείτε και διαχειριστείτε κάθε webhook που έχει ρυθμιστεί στην κοινότητά σας.';

  @override
  String get guildSettingsWebhooksEmpty => 'Δεν υπάρχουν webhooks';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Αυτή η κοινότητα δεν έχει ακόμη κανένα webhook. Μεταβείτε στο $channelSettingsPath για να δημιουργήσετε ένα.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Χρειάζεστε την άδεια \"$permission\" για να προβάλετε και να επεξεργαστείτε τα webhooks για αυτήν την κοινότητα.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Αποτυχία φόρτωσης webhooks';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Παρουσιάστηκε σφάλμα κατά τη φόρτωση των webhooks. Δοκιμάστε ξανά.';

  @override
  String get guildSettingsWebhooksUpdated => 'Τα webhook ενημερώθηκαν';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Αποτυχία ενημέρωσης webhooks';

  @override
  String get guildSettingsUnknownChannel => 'Άγνωστο κανάλι';

  @override
  String get guildSettingsCopiedUrl => 'Το URL αντιγράφηκε στο πρόχειρο';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Καταχωρίστε την κοινότητά σας στην Εξερεύνηση, για να μπορούν άλλοι να τη βρουν και να γίνουν μέλη της.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Δεν υπάρχουν αρκετά μέλη';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count μέλη',
      one: '$count μέλος',
    );
    return 'Η κοινότητά σας χρειάζεται τουλάχιστον $_temp0 για να μπορεί να καταχωριστεί στην Εξερεύνηση.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Κατάσταση:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Σε εκκρεμότητα';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Εγκεκριμένο';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Απορρίφθηκε';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Καταργήθηκε';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Λόγος: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Η κοινότητά σας είναι καταχωρισμένη στην Εξερεύνηση. Μπορείτε να ενημερώσετε τα στοιχεία της καταχώρισής σας παρακάτω ή να την αποσύρετε για να την καταργήσετε.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Η αίτησή σας εκκρεμεί για έλεγχο. Μπορείτε ακόμα να ενημερώσετε τα στοιχεία της καταχώρισής σας ή να αποσύρετε την αίτηση.';

  @override
  String get guildSettingsDiscoveryCategory => 'Κατηγορία';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Επίλεξε την κατηγορία που περιγράφει καλύτερα την κοινότητά σου. Μπορείς να την αλλάξεις οποιαδήποτε στιγμή.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Κύρια γλώσσα';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Η γλώσσα που μιλούν τα περισσότερα μέλη της κοινότητάς σας. Χρησιμοποιείται για το φιλτράρισμα των αποτελεσμάτων στην Εξερεύνηση.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Περιγραφή';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Περιγράψτε την κοινότητά σας';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Απαιτείται περιγραφή.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Η περιγραφή πρέπει να έχει τουλάχιστον $minLength χαρακτήρες.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Η περιγραφή δεν πρέπει να υπερβαίνει τους $maxLength χαρακτήρες.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Προσαρμοσμένες ετικέτες';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Έως $maxTags ετικέτες βοηθούν τους χρήστες να βρουν την κοινότητά σας. Εμφανίζονται όταν κάποιος κάνει αναζήτηση στην Εξερεύνηση.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Προσθέστε μια ετικέτα και πατήστε Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Προσθήκη';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Κατάργηση ετικέτας $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Δεν ήταν δυνατή η προσθήκη ετικέτας';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Οι ετικέτες πρέπει να είναι 2 έως $maxLength χαρακτήρες και να περιέχουν μόνο αλφαριθμητικούς χαρακτήρες.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Μπορείτε να προσθέσετε μόνο έως $maxTags ετικέτες.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Εφαρμογή';

  @override
  String get guildSettingsDiscoverySave => 'Αποθήκευση';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Απόσυρση';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Η αίτηση για την Εξερεύνηση στάλθηκε';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Η καταχώριση στην Εξερεύνηση ενημερώθηκε';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Η αίτηση για την Εξερεύνηση αποσύρθηκε';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Δεν ήταν δυνατή η απόσυρση της αίτησης';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Δοκιμάστε ξανά σε λίγο.';

  @override
  String get guildSettingsMembersSearchHint => 'Αναζήτηση με όνομα χρήστη ή ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count μέλη';
  }

  @override
  String get guildMembersRecentTitle => 'Πρόσφατα μέλη';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Εμφανίζονται $displayedCount από $totalCount συνολικά μέλη';
  }

  @override
  String get guildMembersSort => 'Ταξινόμηση';

  @override
  String get guildSettingsMembersSortNewest => 'Πιο πρόσφατα πρώτα';

  @override
  String get guildMembersSortOldest => 'Παλαιότερα πρώτα';

  @override
  String get guildMembersColumnName => 'Όνομα';

  @override
  String get guildMembersColumnMemberSince => 'Μέλος από';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Έγινε μέλος στο $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Τρόπος συμμετοχής';

  @override
  String get guildMembersColumnRoles => 'Ρόλοι';

  @override
  String get guildMembersFilterMemberSince =>
      'Φιλτράρισμα κατά ημερομηνία εγγραφής μέλους';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Φιλτράρισμα κατά ημερομηνία δημιουργίας λογαριασμού';

  @override
  String get guildMembersFilterJoinMethod => 'Φιλτράρισμα κατά μέθοδο σύνδεσης';

  @override
  String get guildMembersFilterRoles => 'Φιλτράρισμα κατά ρόλους';

  @override
  String get guildMembersFilterAll => 'Όλα';

  @override
  String get guildMembersFilterPast1Hour => 'Τελευταία ώρα';

  @override
  String get guildMembersFilterPast24Hours => 'Τελευταίες 24 ώρες';

  @override
  String get guildMembersFilterPast7Days => 'Τελευταίες 7 ημέρες';

  @override
  String get guildMembersFilterPast2Weeks => 'Τελευταίες 2 εβδομάδες';

  @override
  String get guildMembersFilterPast3Weeks => 'Τελευταίες 3 εβδομάδες';

  @override
  String get guildMembersFilterPast4Weeks => 'Τελευταίες 4 εβδομάδες';

  @override
  String get guildMembersFilterPast3Months => 'Τελευταίοι 3 μήνες';

  @override
  String get guildMembersFilterCustomRange => 'Προσαρμοσμένο εύρος...';

  @override
  String get guildMembersDateRangeTitle => 'Προσαρμοσμένο εύρος ημερομηνιών';

  @override
  String get guildMembersDateAfter => 'Μετά την ημερομηνία';

  @override
  String get guildMembersDateBefore => 'Πριν από την ημερομηνία';

  @override
  String get guildMembersClearAll => 'Εκκαθάριση όλων';

  @override
  String get guildMembersRowsPerPage => 'Σειρές ανά σελίδα';

  @override
  String get guildMembersEmptySearch =>
      'Κανείς δεν ταιριάζει με αυτήν την αναζήτηση.';

  @override
  String get guildMembersLoadError =>
      'Κάτι πήγε στραβά κατά τη φόρτωση των μελών. Δοκιμάστε ξανά αργότερα.';

  @override
  String get guildMembersIndexing => 'Ευρετηρίαση μελών…';

  @override
  String get guildMembersJoinSourceCreator => 'Δημιουργός κοινότητας';

  @override
  String get guildMembersJoinSourceInvite => 'Πρόσκληση';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Πρόσκληση ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Προσκλήθηκε από τον/την $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl =>
      'Διεύθυνση URL προσαρμοσμένης μορφής';

  @override
  String get guildMembersJoinSourceBotInvite => 'Πρόσκληση bot';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Διαχειριστής πλατφόρμας';

  @override
  String get guildMembersJoinSourceDiscovery => 'Εξερεύνηση';

  @override
  String get guildMembersJoinMethodUnknown => 'Άγνωστο';

  @override
  String get guildMembersCommunityOwner => 'Κάτοχος κοινότητας';

  @override
  String get guildMembersViewAllRoles => 'Προβολή όλων των ρόλων';

  @override
  String get guildMembersJoinedJustNow => 'Μόλις τώρα';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count λεπτά πριν',
      one: '$count λεπτό πριν',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'πριν από $count ώρες',
      one: 'πριν από $count ώρα',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Μέλη';

  @override
  String get guildSettingsInvitesTitle => 'Προσκλήσεις';

  @override
  String get guildSettingsInvitesDescription =>
      'Δείτε όλες τις προσκλήσεις για αυτήν την κοινότητα. Για να δημιουργήσετε μια νέα πρόσκληση, μεταβείτε σε ένα κανάλι και χρησιμοποιήστε το κουμπί πρόσκλησης.';

  @override
  String get guildSettingsInvitesEmpty => 'Δεν υπάρχουν σύνδεσμοι πρόσκλησης';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Αυτή η κοινότητα δεν έχει συνδέσμους πρόσκλησης ακόμα. Μεταβείτε σε ένα κανάλι και δημιουργήστε μια πρόσκληση για να προσκαλέσετε άτομα.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Αποτυχία φόρτωσης προσκλήσεων';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Παρουσιάστηκε σφάλμα κατά τη φόρτωση των προσκλήσεων. Δοκιμάστε ξανά.';

  @override
  String get guildSettingsInvitesTryAgain => 'Δοκιμάστε ξανά';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Εμφάνιση ημερομηνίας δημιουργίας αντί για ημερομηνία λήξης';

  @override
  String get guildSettingsInvitesPauseInvites => 'Παύση προσκλήσεων';

  @override
  String get guildSettingsInvitesEnableInvites => 'Ενεργοποίηση προσκλήσεων';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Παύση προσκλήσεων για αυτήν την κοινότητα';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Ενεργοποίηση προσκλήσεων για αυτήν την κοινότητα';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Παύση προσκλήσεων; Οι νέοι χρήστες δεν θα μπορούν να μπουν μέσω συνδέσμων πρόσκλησης μέχρι να τις ενεργοποιήσετε ξανά. Τα υπάρχοντα μέλη δεν θα επηρεαστούν.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Ενεργοποίηση προσκλήσεων; Οι χρήστες θα μπορούν να ξαναμπούν σε αυτήν την κοινότητα μέσω συνδέσμων πρόσκλησης.';

  @override
  String get guildSettingsInvitesPause => 'Παύση';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Οι προσκλήσεις έχουν τεθεί σε παύση για αυτήν την κοινότητα.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Οι προσκλήσεις έχουν τεθεί σε παύση επειδή το $productName εντόπισε μια πιθανή επιδρομή. Οι νέοι χρήστες δεν μπορούν να συμμετάσχουν αυτήν τη στιγμή.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Προσκαλών:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Κανάλι:';

  @override
  String get guildSettingsInvitesLabelCode => 'Κωδικός:';

  @override
  String get guildSettingsInvitesLabelUses => 'Χρήσεις:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Δημιουργήθηκε:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Λήγει:';

  @override
  String get guildSettingsInvitesUnknown => 'Άγνωστο';

  @override
  String get guildSettingsInvitesNoCategory => 'Χωρίς κατηγορία';

  @override
  String get guildSettingsInvitesExpired => 'Έληξε';

  @override
  String get guildSettingsInvitesNever => 'Ποτέ';

  @override
  String get guildSettingsInvitesCopyLink => 'Αντιγραφή συνδέσμου πρόσκλησης';

  @override
  String get guildSettingsInvitesRevoke => 'Ανάκληση πρόσκλησης';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Δεν ήταν δυνατή η ανάκληση της πρόσκλησης';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Ο σύνδεσμος ενδέχεται να εξακολουθεί να λειτουργεί. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get guildSettingsBansDescription =>
      'Προβολή και διαχείριση αποκλεισμένων χρηστών.';

  @override
  String get guildSettingsBansSearchHint => 'Αναζήτηση αποκλεισμών';

  @override
  String get guildSettingsBansEmpty => 'Δεν υπάρχουν αποκλεισμένοι χρήστες.';

  @override
  String get guildSettingsBanExpiresLabel => 'Λήγει';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Δεν βρέθηκαν αποκλεισμοί που να ταιριάζουν με την αναζήτησή σας.';

  @override
  String get guildSettingsBanDetailsTitle => 'Λεπτομέρειες αποκλεισμού';

  @override
  String get guildSettingsBanViewDetails => 'Προβολή λεπτομερειών';

  @override
  String get guildSettingsBannedOn => 'Αποκλείστηκε στις';

  @override
  String get guildSettingsBannedBy => 'Αποκλείστηκε από';

  @override
  String get guildSettingsRevokeBanTitle => 'Ανάκληση αποκλεισμού';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Είστε σίγουροι ότι θέλετε να ανακαλέσετε τον αποκλεισμό για τον/την $displayName; Θα μπορεί να επανέλθει στην κοινότητα.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Ανακλήθηκε ο αποκλεισμός για τον/την $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Ρυθμίσεις κοινότητας';

  @override
  String get guildSettingsDeleteCommunity => 'Διαγραφή κοινότητας';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Είστε σίγουροι ότι θέλετε να διαγράψετε αυτήν την κοινότητα; Αυτή η ενέργεια δεν μπορεί να αναιρεθεί. Όλα τα κανάλια, τα μηνύματα και οι ρυθμίσεις θα διαγραφούν οριστικά.';

  @override
  String get guildSettingsCommunityDeleted => 'Η κοινότητα διαγράφηκε';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Δεν ήταν δυνατή η διαγραφή αυτής της κοινότητας';

  @override
  String get guildSettingsCategoryExpressions => 'Εκφράσεις';

  @override
  String get guildSettingsCategoryCommunity => 'Κοινότητα';

  @override
  String get guildSettingsCategoryIntegrations => 'Ενσωματώσεις';

  @override
  String get guildSettingsCategoryPeople => 'Άτομα';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Επωνυμία';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Ενημερώστε το εικονίδιο, το όνομα, το banner και το φόντο πρόσκλησης';

  @override
  String get guildSettingsOverviewBannerUpload => 'Ανέβασμα banner';

  @override
  String get guildSettingsOverviewIdleTitle => 'Ρυθμίσεις αδράνειας';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Ρυθμίστε το κανάλι AFK και το χρονικό όριο';

  @override
  String get guildSettingsOverviewSystemTitle => 'Σύστημα & καλωσόρισμα';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Επιλέξτε προορισμό για μηνύματα συστήματος και καλωσορίσματος';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Προεπιλεγμένες ειδοποιήσεις';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Οι κοινότητες με πάνω από 250 άτομα αναγκάζονται να χρησιμοποιούν τη ρύθμιση \"μόνο αναφορές\". Η αρχική σας ρύθμιση διατηρείται και θα αποκατασταθεί αν η κοινότητα πέσει κάτω από 250 μέλη.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Να επιτρέπονται ευέλικτα ονόματα καναλιών κειμένου';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Απόκρυψη στέμματος ιδιοκτήτη κοινότητας';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Ξεχωριστό banner';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Εμφανίζει το banner στη δική του ενότητα κάτω από την κεφαλίδα της κοινότητας.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Ανέβασμα εικονιδίου';

  @override
  String get guildSettingsOverviewRemoveImage => 'Αφαίρεση';

  @override
  String get guildSettingsOverviewSplashTitle => 'Φόντο πρόσκλησης';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Φόντο ενσωμάτωσης συνομιλίας';

  @override
  String get guildSettingsOverviewUploadBackground => 'Ανέβασμα φόντου';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Δεν υπάρχει banner κοινότητας';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Χωρίς φόντο πρόσκλησης';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Προεπισκόπηση';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Δείτε πώς φαίνεται η πρόσκλησή σας στους επισκέπτες.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Ονόματα καναλιών κειμένου';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Στέμμα κατόχου κοινότητας';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Ρυθμίστε αν το εικονίδιο της κορώνας εμφανίζεται δίπλα στον διαχειριστή της κοινότητας';

  @override
  String get guildSettingsSplashCardAlignment => 'Στοίχιση κάρτας';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Κέντρο';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Αριστερά';

  @override
  String get guildSettingsSplashAlignmentRight => 'Δεξιά';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Εφαρμόζεται μόνο σε μεγάλες οθόνες.';

  @override
  String get permissionReadMessageHistory => 'Ανάγνωση ιστορικού μηνυμάτων';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Αλλαγή του τι μπορούν να δουν οι χρήστες χωρίς \"$permission\"';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Χρησιμοποιήστε μια ειδική φόρμα για να ορίσετε μια ημερομηνία ορίου στο ιστορικό μηνυμάτων για μέλη που δεν έχουν την άδεια $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Όριο ιστορικού μηνυμάτων';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Όριο ιστορικού μηνυμάτων';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Ενεργοποίηση ορίου ιστορικού μηνυμάτων';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Ημερομηνία ορίου';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Μέλη χωρίς Ανάγνωση Ιστορικού Μηνυμάτων μπορούν να δουν μηνύματα που στάλθηκαν μετά από αυτήν την ημερομηνία.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Το όριο ιστορικού μηνυμάτων ενημερώθηκε';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Να επιτρέπονται κεφαλαία γράμματα και κενά στα ονόματα των καναλιών κειμένου. Η απενεργοποίηση περιορίζει τα ονόματα σε πεζά με παύλες και κάτω παύλες.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Αποκρύπτει το εικονίδιο της κορώνας δίπλα στον διαχειριστή της κοινότητας σε όλες τις εμφανίσεις.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Τα κινούμενα εικονίδια απαιτούν τη δυνατότητα κοινότητας \"Animated Icon\".';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Τα κινούμενα banners απαιτούν τη δυνατότητα κοινότητας \"Animated Banner\".';

  @override
  String get guildSettingsAfkChannel => 'Κανάλι αδράνειας / AFK';

  @override
  String get guildSettingsAfkChannelHint =>
      'Μετακίνηση μελών σε αυτό το κανάλι όταν είναι AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Χωρίς κανάλι AFK';

  @override
  String get guildSettingsAfkTimeout => 'Χρονικό όριο αδράνειας';

  @override
  String get guildSettingsAfkTimeout1Min => '1 λεπτό';

  @override
  String get guildSettingsAfkTimeout5Min => '5 λεπτά';

  @override
  String get guildSettingsAfkTimeout15Min => '15 λεπτά';

  @override
  String get guildSettingsAfkTimeout30Min => '30 λεπτά';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 ώρα';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds δευτερόλεπτα';
  }

  @override
  String get guildSettingsSystemChannel => 'Κανάλι προορισμού';

  @override
  String get guildSettingsSystemChannelHint =>
      'Μηνύματα καλωσορίσματος και συστήματος θα εμφανίζονται εδώ.';

  @override
  String get guildSettingsNoSystemChannel => 'Δεν υπάρχει κανάλι συστήματος';

  @override
  String get guildSettingsHideJoinMessages => 'Απόκρυψη μηνυμάτων εισόδου';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Καταργεί τα μηνύματα εισόδου στο κανάλι προορισμού.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Προεπιλεγμένες ρυθμίσεις ειδοποιήσεων';

  @override
  String get guildSettingsNotificationsAll => 'Όλα τα μηνύματα';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Ειδοποίηση για όλα τα μηνύματα';

  @override
  String get guildSettingsNotificationsMentions => 'Μόνο αναφορές';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Ειδοποίηση μόνο για αναφορές';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Μέγιστο 10MB. Ελάχιστο: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Μέγιστο 10MB. Ελάχιστο: 960×540px (16:9). Εμφανίζεται σε ενσωματώσεις πρόσκλησης στη συνομιλία.';

  @override
  String get guildSettingsModerationContentFilterTitle =>
      'Φιλτράρισμα περιεχομένου';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Αυτόματος έλεγχος των μηνυμάτων για ακατάλληλο περιεχόμενο σε κανάλια που δεν έχουν επισημανθεί για περιεχόμενο ενηλίκων.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Οι κοινότητες που εμφανίζονται στην Εξερεύνηση πρέπει να σαρώνουν τα μηνύματα από όλα τα μέλη. Δεν μπορείτε να αλλάξετε αυτή τη ρύθμιση όσο η κοινότητά σας εμφανίζεται στην Εξερεύνηση.';

  @override
  String get guildSettingsContentFilterOff => 'Ανενεργό';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Άσε την κοινότητα να συντονίζεται μόνη της';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Φιλτράρισμα μελών χωρίς ρόλους';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Προτείνεται για τις περισσότερες κοινότητες';

  @override
  String get guildSettingsContentFilterAll => 'Φιλτράρισμα όλων';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Μέγιστη προστασία για χώρους φιλικούς προς την οικογένεια';

  @override
  String get guildSettingsContentWarningToggle =>
      'Εμφάνιση προειδοποίησης περιεχομένου';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Ενεργοποιεί μια προτροπή συναίνεσης πριν από την είσοδο σε οποιοδήποτε κανάλι.';

  @override
  String get guildSettingsContentWarningText =>
      'Προσαρμοσμένο κείμενο προειδοποίησης';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Περιέχει ευαίσθητο περιεχόμενο.';

  @override
  String get guildSettingsModeration2faTitle => 'Απαίτηση 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Απαιτήστε έλεγχο ταυτότητας δύο παραγόντων για τους διαχειριστές πριν μπορέσουν να αποκλείσουν, να αποβάλουν, να θέσουν σε παύση ή να αφαιρέσουν μηνύματα.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Απαίτηση 2FA για ενέργειες συντονισμού';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Ενεργοποιήστε το 2FA στον λογαριασμό σας για να αλλάξετε αυτήν τη ρύθμιση';

  @override
  String get guildSettingsEmojiSearchHint => 'Αναζήτηση emoji';

  @override
  String get guildSettingsEmojiUploadTitle => 'Ανέβασμα emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Θέσεις για emoji';

  @override
  String get guildSettingsEmojiDropZone =>
      'Σύρετε και αποθέστε αρχεία emoji εδώ';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Αποτυχία φόρτωσης emoji. Δοκιμάστε ξανά αργότερα.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Δεν βρέθηκαν emoji που να ταιριάζουν στην αναζήτησή σου.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Έχετε φτάσει τον μέγιστο αριθμό emoji. Διαγράψτε κάποια υπάρχοντα emoji για να δημιουργήσετε χώρο.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Τα ονόματα emoji πρέπει να έχουν τουλάχιστον 2 χαρακτήρες και μπορούν να χρησιμοποιούν γράμματα, αριθμούς και κάτω παύλες. Τα emoji πρέπει να είναι μικρότερα από $maxSize. Οι στατικές εικόνες αλλάζουν μέγεθος σε 128x128 εικονοστοιχία και συμπιέζονται αυτόματα. Τα κινούμενα emoji και τα SVG πρέπει να είναι ήδη εντός του ορίου.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Δεν ήταν δυνατή η προσθήκη ορισμένων emoji';

  @override
  String get guildSettingsEmojiRenameTitle => 'Μετονομασία emoji';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2-32 χαρακτήρες, γράμματα, αριθμοί, κάτω παύλες.';

  @override
  String get guildSettingsEmojiColumnName => 'Όνομα';

  @override
  String get guildSettingsEmojiColumnUploader => 'Ανέβηκε από';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Διαγραφή emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Διαγραφή του :$name:; Δεν αναιρείται.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Εκκαθάριση αυτού του emoji από τον χώρο αποθήκευσης και το CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Το όνομα emoji πρέπει να έχει τουλάχιστον 2 χαρακτήρες';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Το όνομα emoji πρέπει να έχει έως 32 χαρακτήρες';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Μη έγκυρο όνομα emoji';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Δεν ήταν δυνατή η μετονομασία αυτού του emoji';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Δεν ήταν δυνατή η διαγραφή αυτού του emoji';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Να επιτρέπεται σε άλλους να κλωνοποιούν τα emoji σου';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Όταν είναι ενεργοποιημένο, τα μέλη άλλων κοινοτήτων μπορούν να χρησιμοποιήσουν τη συντόμευση \"Κλωνοποίηση\" με ένα κλικ εντός της εφαρμογής για τα προσαρμοσμένα emoji σας. Αυτό δεν τους εμποδίζει να αποθηκεύσουν την εικόνα και να την ανεβάσουν οι ίδιοι.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Να επιτρέπεται σε άλλους να αντιγράφουν τα αυτοκόλλητά σου';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Όταν είναι ενεργοποιημένο, τα μέλη άλλων κοινοτήτων μπορούν να χρησιμοποιήσουν την εντός εφαρμογής συντόμευση \"Κλωνοποίηση\" με ένα κλικ στα προσαρμοσμένα αυτοκόλλητά σας. Αυτό δεν τους εμποδίζει να αποθηκεύσουν την εικόνα και να την ανεβάσουν οι ίδιοι.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Μόνο μέλη με την άδεια \"$permission\" μπορούν να αλλάξουν αυτό.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Δεν ήταν δυνατή η ενημέρωση της κλωνοποίησης emoji';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Δεν ήταν δυνατή η ενημέρωση της κλωνοποίησης αυτοκόλλητων';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Μη κινούμενα emoji ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Κινούμενα emoji ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Αναζήτηση αυτοκόλλητων';

  @override
  String get guildSettingsStickerSlotsTitle => 'Θέσεις για αυτοκόλλητα';

  @override
  String get guildSettingsStickerUploadTitle => 'Ανέβασμα αυτοκόλλητου';

  @override
  String get guildSettingsStickerDropZone =>
      'Σύρετε και αποθέστε ένα αρχείο αυτοκόλλητου εδώ (ένα κάθε φορά)';

  @override
  String get guildSettingsStickerDensity => 'Πυκνότητα αυτοκόλλητων';

  @override
  String get guildSettingsStickerDensityCozy => 'Άνετο';

  @override
  String get guildSettingsStickerDensityCompact => 'Συμπαγής';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Αποτυχία φόρτωσης αυτοκόλλητων';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Παρουσιάστηκε σφάλμα κατά τη φόρτωση των αυτοκόλλητων. Δοκιμάστε ξανά.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Δεν βρέθηκαν αυτοκόλλητα που να ταιριάζουν στην αναζήτησή σας.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Έχετε φτάσει τον μέγιστο αριθμό αυτοκόλλητων. Διαγράψτε μερικά υπάρχοντα αυτοκόλλητα για να δημιουργήσετε χώρο.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Τα αυτοκόλλητα αποθηκεύονται σε 320x320 εικονοστοιχία και πρέπει να είναι μικρότερα από $maxSize. Οι στατικές εικόνες αλλάζουν αυτόματα μέγεθος και συμπιέζονται. Τα κινούμενα αυτοκόλλητα και τα SVG πρέπει να είναι ήδη εντός του ορίου.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Προσθήκη αυτοκόλλητου';

  @override
  String get guildSettingsStickerEditTitle => 'Επεξεργασία αυτοκόλλητου';

  @override
  String get guildSettingsStickerNameLabel => 'Όνομα';

  @override
  String get guildSettingsStickerNameHint => 'Το τέλειο αυτοκόλλητό μου';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Περιγραφή';

  @override
  String get guildSettingsStickerDescriptionHint => 'Περιγράψτε το αυτοκόλλητο';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Ετικέτες ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Προσθήκη ετικέτας';

  @override
  String get guildSettingsStickerTagAdd => 'Προσθήκη';

  @override
  String get guildSettingsStickerNameRequired => 'Απαιτείται όνομα';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Το όνομα πρέπει να έχει τουλάχιστον 2 χαρακτήρες';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Το όνομα πρέπει να έχει έως 30 χαρακτήρες';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Η περιγραφή πρέπει να είναι έως 500 χαρακτήρες';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Δεν ήταν δυνατή η δημιουργία αυτού του αυτοκόλλητου';

  @override
  String get guildSettingsStickerDeleteTitle => 'Διαγραφή αυτοκόλλητου';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Διαγραφή του \"$name\"; δεν μπορεί να αναιρεθεί.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Εκκαθάριση αυτού του αυτοκόλλητου από τον χώρο αποθήκευσης και το CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Αδυναμία διαγραφής αυτού του αυτοκόλλητου';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Για να δημιουργήσεις ένα webhook, άνοιξε το $channelSettingsPath. Μπορείς ακόμα να επεξεργαστείς και να οργανώσεις όλα τα υπάρχοντα webhooks εδώ.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Αποκλεισμένοι χρήστες';

  @override
  String get guildSettingsInvitesTableInviter => 'Προσκαλών';

  @override
  String get guildSettingsInvitesTableChannel => 'Κανάλι';

  @override
  String get guildSettingsInvitesTableCode => 'Κωδικός';

  @override
  String get guildSettingsInvitesTableUses => 'Χρήσεις';

  @override
  String get guildSettingsInvitesTableCreated => 'Δημιουργήθηκε';

  @override
  String get guildSettingsInvitesTableExpires => 'Λήγει';

  @override
  String get guildSettingsAuditLogFilterUser => 'Φιλτράρισμα κατά χρήστη';

  @override
  String get guildSettingsAuditLogFilterAction => 'Φιλτράρισμα κατά ενέργεια';

  @override
  String get createDm => 'Δημιουργία DM';

  @override
  String get createGroupDm => 'Δημιουργία ομαδικής συνομιλίας';

  @override
  String get createDmNewMessage => 'Νέο μήνυμα';

  @override
  String get createDmSelectFriends => 'Επιλογή φίλων';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Επιλέξτε φίλους για αποστολή μηνύματος.';

  @override
  String get createDmSearchFriends => 'Αναζήτηση φίλων';

  @override
  String get createDmNoFriendsFound => 'Δεν βρέθηκαν φίλοι';

  @override
  String get createDmNoFriendsYet => 'Δεν έχετε φίλους ακόμα';

  @override
  String get createDmClaimToStartDms =>
      'Διεκδικήστε τον λογαριασμό σας για να ξεκινήσετε DM.';

  @override
  String get createDmVerifyToStartDms =>
      'Επαληθεύστε το email σας για να ξεκινήσετε DM.';

  @override
  String get createDmVerifyYourEmail => 'Επαληθεύστε το email σας';

  @override
  String get createDmNewGroup => 'Νέα ομάδα';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Δημιουργία νέας ομάδας με τον/την $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Επιβεβαίωση νέας ομάδας';

  @override
  String get createDmCreateNewGroup => 'Δημιουργία νέας ομάδας';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Κατάργηση $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Έχετε ήδη μια ομάδα με αυτούς τους χρήστες. Θέλετε όντως να δημιουργήσετε μια νέα; Κανένα πρόβλημα!';

  @override
  String get createDmNoActivityYet => 'Καμία δραστηριότητα ακόμα';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Ορισμένοι χρήστες δεν μπορούν να προστεθούν';

  @override
  String get createDmCreateWithoutThem => 'Δημιουργία χωρίς αυτούς';

  @override
  String get createDmUnaddableIntro =>
      'Τα παρακάτω άτομα δεν μπορούν να προστεθούν σε αυτήν την ομαδική συνομιλία:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Δημιουργία της ομαδικής συνομιλίας με τους υπόλοιπους $count παραλήπτη(ες) και παράλειψη των άλλων;';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Δεν υπάρχουν άλλοι παραλήπτες για να δημιουργήσετε ομαδική συνομιλία.';

  @override
  String get createDmUnaddableUserNotFound => 'Ο χρήστης δεν βρέθηκε';

  @override
  String get createDmUnaddableBlocked =>
      'Δεν μπορείτε να στείλετε μήνυμα σε αυτόν τον χρήστη';

  @override
  String get createDmUnaddableNotFriends => 'Δεν είναι στη λίστα φίλων σας';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Δεν επιτρέπει την προσθήκη σε ομαδικές συνομιλίες';

  @override
  String get dmListMessagesTitle => 'Μηνύματα';

  @override
  String get dmListDirectMessagesTitle => 'Απευθείας μηνύματα';

  @override
  String get dmListFriendsButton => 'Φίλοι';

  @override
  String get keybindsSearchShortcuts => 'Αναζήτηση συντομεύσεων';

  @override
  String get keybindSectionDefaults => 'Προεπιλογές';

  @override
  String get keybindSectionMessages => 'Μηνύματα';

  @override
  String get keybindSectionNavigation => 'Πλοήγηση';

  @override
  String get keybindSectionDragAndDrop => 'Μεταφορά και απόθεση';

  @override
  String get keybindSectionChat => 'Συνομιλία';

  @override
  String get keybindSectionVoiceAndVideo => 'Φωνή και βίντεο';

  @override
  String get keybindSectionMisc => 'Διάφορα';

  @override
  String get keybindActionShowShortcutsList =>
      'Εμφάνιση λίστας συντομεύσεων πληκτρολογίου';

  @override
  String get keybindActionCopyText => 'Αντιγραφή κειμένου';

  @override
  String get keybindActionMarkUnread => 'Σήμανση ως μη αναγνωσμένου';

  @override
  String get keybindActionFocusTextarea => 'Εστίαση στο πεδίο κειμένου';

  @override
  String get keybindActionSwitchCommunities => 'Εναλλαγή μεταξύ κοινοτήτων';

  @override
  String get keybindActionSwitchChannels => 'Εναλλαγή καναλιών';

  @override
  String get keybindActionHistoryBack =>
      'Μετακίνηση προς τα πίσω στο ιστορικό καναλιών που προβλήθηκαν';

  @override
  String get keybindActionHistoryForward =>
      'Μετακίνηση προς τα εμπρός στο ιστορικό καναλιών που προβλήθηκαν';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Μετάβαση μεταξύ μη αναγνωσμένων καναλιών';

  @override
  String get keybindActionJumpMentionChannels =>
      'Μετάβαση μεταξύ μη αναγνωσμένων καναλιών με αναφορές';

  @override
  String get keybindActionJumpCurrentCall => 'Μετάβαση στην τρέχουσα κλήση';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Εναλλαγή μεταξύ τελευταίας κοινότητας και DM';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Εναλλαγή στην προηγούμενη κοινότητα ή στα DM';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Εναλλαγή στην επόμενη κοινότητα ή στα DM';

  @override
  String get keybindActionGoToDms => 'Μετάβαση στα απευθείας μηνύματα';

  @override
  String get keybindActionGoToFirstCommunity => 'Μετάβαση στην πρώτη κοινότητα';

  @override
  String get keybindActionGoToSecondCommunity =>
      'Μετάβαση στη δεύτερη κοινότητα';

  @override
  String get keybindActionGoToThirdCommunity => 'Μετάβαση στην τρίτη κοινότητα';

  @override
  String get keybindActionGoToFourthCommunity =>
      'Μετάβαση στην τέταρτη κοινότητα';

  @override
  String get keybindActionGoToFifthCommunity =>
      'Μετάβαση στην πέμπτη κοινότητα';

  @override
  String get keybindActionGoToSixthCommunity => 'Μετάβαση στην έκτη κοινότητα';

  @override
  String get keybindActionGoToSeventhCommunity =>
      'Μετάβαση στην έβδομη κοινότητα';

  @override
  String get keybindActionGoToEighthCommunity =>
      'Μετάβαση στην όγδοη κοινότητα';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Εμφάνιση/απόκρυψη γρήγορης εναλλαγής';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Δημιουργία ή συμμετοχή σε κοινότητα';

  @override
  String get keybindActionStartDragAndDrop => 'Έναρξη μεταφοράς και απόθεσης';

  @override
  String get keybindActionMove => 'Μετακίνηση';

  @override
  String get keybindActionDropItem => 'Απόθεση αντικειμένου';

  @override
  String get keybindActionCancel => 'Ακύρωση';

  @override
  String get keybindActionMarkCommunityRead =>
      'Σήμανση κοινότητας ως αναγνωσμένης';

  @override
  String get keybindActionMarkChannelRead => 'Σήμανση καναλιού ως αναγνωσμένου';

  @override
  String get keybindActionStartGroupDm => 'Έναρξη ομαδικής συνομιλίας';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Εναλλαγή καρφιτσωμένων μηνυμάτων';

  @override
  String get keybindActionToggleInbox => 'Εναλλαγή εισερχομένων';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Σήμανση του πρώτου καναλιού εισερχομένων ως αναγνωσμένου';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Σήμανση όλων των καναλιών εισερχομένων ως αναγνωσμένων';

  @override
  String get keybindActionToggleMemberList =>
      'Εναλλαγή λίστας μελών ή φωνητικής συνομιλίας';

  @override
  String get keybindActionToggleEmojiPicker => 'Εναλλαγή επιλογέα emoji';

  @override
  String get keybindActionToggleGifPicker => 'Εναλλαγή επιλογέα GIF';

  @override
  String get keybindActionToggleStickerPicker =>
      'Εναλλαγή επιλογέα αυτοκόλλητων';

  @override
  String get keybindActionScrollChatUp => 'Κύλιση συνομιλίας προς τα πάνω';

  @override
  String get keybindActionScrollChatDown => 'Κύλιση συνομιλίας προς τα κάτω';

  @override
  String get keybindActionJumpOldestUnread =>
      'Μετάβαση στο παλαιότερο μη αναγνωσμένο μήνυμα';

  @override
  String get keybindActionFocusComposer => 'Εστίαση στο πεδίο κειμένου';

  @override
  String get keybindActionUploadFile => 'Ανέβασμα αρχείου';

  @override
  String get keybindActionCopyChannelLink => 'Αντιγραφή συνδέσμου καναλιού';

  @override
  String get keybindActionToggleSavedMedia =>
      'Εναλλαγή αποθηκευμένων πολυμέσων';

  @override
  String get keybindActionSendVoiceMessage => 'Αποστολή φωνητικού μηνύματος';

  @override
  String get keybindActionAnswerCall => 'Απάντηση στην εισερχόμενη κλήση';

  @override
  String get keybindActionDeclineCall => 'Απόρριψη εισερχόμενης κλήσης';

  @override
  String get keybindActionStartDmCall => 'Έναρξη κλήσης σε DM ή ομάδα';

  @override
  String get keybindActionToggleSoundboard => 'Εναλλαγή πίνακα ήχων';

  @override
  String get keybindActionToggleCompactCallView =>
      'Ανάπτυξη ή σύμπτυξη της συμπαγούς προβολής κλήσης';

  @override
  String get keybindActionPushToTalkPriority => 'Push to talk (προτεραιότητα)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Προτεραιότητα φωνητικής δραστηριότητας';

  @override
  String get keybindActionOpenHelp => 'Άνοιγμα βοήθειας';

  @override
  String get keybindActionSearchMessages => 'Αναζήτηση μηνυμάτων';

  @override
  String get keybindActionOpenContextMenu => 'Άνοιγμα του μενού περιβάλλοντος';

  @override
  String get keybindActionOpenSettings => 'Άνοιγμα ρυθμίσεων';

  @override
  String get keybindActionOpenThemeStudio =>
      'Άνοιγμα αναδυόμενου παραθύρου στούντιο θεμάτων';

  @override
  String get keybindActionZoomIn => 'Μεγέθυνση';

  @override
  String get keybindActionZoomOut => 'Σμίκρυνση';

  @override
  String get keybindActionZoomReset => 'Επαναφορά ζουμ';

  @override
  String get clipboardPasteFailed =>
      'Δεν ήταν δυνατή η επικόλληση. Το πρόχειρο ήταν κενό ή μπλοκαρισμένο για αυτήν την εφαρμογή.';

  @override
  String get homeQuickActionDms => 'Άμεσα μηνύματα';

  @override
  String get assistantNeedsLogin => 'Open the app and sign in first.';

  @override
  String get assistantNotInVoice => 'Δεν βρίσκεστε σε κλήση.';

  @override
  String get assistantNotFound => 'Couldn\'t find that.';

  @override
  String get assistantDmsDisabled =>
      'Τα απευθείας μηνύματα είναι απενεργοποιημένα σε αυτήν την παρουσία.';

  @override
  String get assistantFailed => 'Couldn\'t complete that.';

  @override
  String get assistantOkMuted => 'Το μικρόφωνο είναι σε σίγαση.';

  @override
  String get assistantOkUnmuted => 'Η σίγαση του μικροφώνου καταργήθηκε.';

  @override
  String get assistantOkLeftVoice => 'Αποχωρήσατε από το φωνητικό κανάλι.';

  @override
  String get assistantOkJoinedVoice => 'Σύνδεση στο φωνητικό κανάλι.';

  @override
  String get assistantOkStartedCall => 'Ξεκινάω την κλήση.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Η κατάσταση ορίστηκε σε $status.';
  }

  @override
  String get assistantOkOpened => 'Opening the app.';

  @override
  String get assistantOkMessageSent => 'Το μήνυμα στάλθηκε.';

  @override
  String get assistantOkCustomStatusSet =>
      'Η προσαρμοσμένη κατάσταση ενημερώθηκε.';

  @override
  String get assistantOkCustomStatusCleared =>
      'Η προσαρμοσμένη κατάσταση διαγράφηκε.';

  @override
  String get guildNavbarAnnouncementChannel => 'Κανάλι ανακοινώσεων';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Δημοσιεύστε ενημερώσεις που άλλες κοινότητες μπορούν να παρακολουθήσουν στα δικά τους κανάλια';

  @override
  String get channelDetailsAnnouncementChannel => 'Κανάλι ανακοινώσεων';

  @override
  String get channelSettingsAnnouncementChannel => 'Κανάλι ανακοινώσεων';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Επιτρέπει σε άλλες κοινότητες να ακολουθούν αυτό το κανάλι και να λαμβάνουν αντίγραφα όσων δημοσιεύετε.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Να σταματήσει να είναι κανάλι ανακοινώσεων;';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count κανάλια παρακολουθούν αυτό το κανάλι. Η μετατροπή του σε κανάλι κειμένου καταργεί αυτές τις παρακολουθήσεις.',
      one:
          '$count κανάλι παρακολουθεί αυτό το κανάλι. Η μετατροπή του σε κανάλι κειμένου καταργεί αυτήν την παρακολούθηση.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Αν μετατρέψετε αυτό το κανάλι σε κανάλι κειμένου, κανένα κανάλι δεν θα το παρακολουθεί πλέον.';

  @override
  String get channelSettingsConvertChannel => 'Μετατροπή';

  @override
  String get channelSettingsConvertFailed =>
      'Αδυναμία μετατροπής αυτού του καναλιού';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Άλλα κανάλια παρακολουθούν ακόμα αυτό το κανάλι. Καταργήστε αυτές τις παρακολουθήσεις πριν το μετατρέψετε.';

  @override
  String get channelMenuFollow => 'Παρακολούθηση καναλιού';

  @override
  String get channelFollowTitle => 'Παρακολούθηση αυτού του καναλιού';

  @override
  String get channelFollowBody =>
      'Επιλέξτε πού θα δημοσιεύονται τα μηνύματά του. Μπορείτε να καταργήσετε την παρακολούθηση οποιαδήποτε στιγμή από τις ρυθμίσεις της Κοινότητας → Webhooks.';

  @override
  String get channelFollowCommunity => 'Κοινότητα';

  @override
  String get channelFollowChannel => 'Κανάλι';

  @override
  String get channelFollowAgeWarning =>
      'Αυτό είναι ένα κανάλι με περιορισμούς ηλικίας. Οι ενημερώσεις μπορούν να σταλούν μόνο σε κανάλια με περιορισμούς ηλικίας.';

  @override
  String get channelFollowContentWarning =>
      'Αυτό το κανάλι έχει προειδοποίηση περιεχομένου. Οι ενημερώσεις μπορούν να σταλούν μόνο σε κανάλια με προειδοποίηση περιεχομένου ή περιορισμό ηλικίας.';

  @override
  String get channelFollowHiddenHint =>
      'Οι κοινότητες και τα κανάλια όπου δεν μπορείτε να διαχειριστείτε webhooks είναι κρυφά.';

  @override
  String get channelFollowEmpty =>
      'Δεν μπορείτε να διαχειριστείτε webhook σε καμία κοινότητα. Ζητήστε από έναν διαχειριστή να παρακολουθήσει αυτό το κανάλι.';

  @override
  String get channelFollowSubmit => 'Παρακολούθηση';

  @override
  String get channelFollowFailed =>
      'Δεν ήταν δυνατή η παρακολούθηση αυτού του καναλιού.';

  @override
  String get channelFollowSuccessTitle => 'Οι ενημερώσεις έρχονται!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Τα μηνύματα που δημοσιεύονται στο $sourceName θα εμφανίζονται στο #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Εντάξει!';

  @override
  String get channelFollowBarrier =>
      'Παρακολουθήστε αυτό το κανάλι για να λαμβάνετε αυτές τις ανακοινώσεις σε ένα κανάλι της επιλογής σας.';

  @override
  String get channelHeaderFollow => 'Παρακολούθηση καναλιού';

  @override
  String get chatMessagePublish => 'Δημοσίευση';

  @override
  String get chatMessagePublished => 'Δημοσιεύτηκε';

  @override
  String get chatMessagePublishConfirmTitle => 'Δημοσίευση μηνύματος;';

  @override
  String get chatMessagePublishConfirmBody =>
      'Αυτό στέλνει ένα αντίγραφο σε κάθε κανάλι που παρακολουθεί αυτό το κανάλι.';

  @override
  String get chatMessagePublishedToast => 'Το μήνυμα δημοσιεύτηκε';

  @override
  String get chatMessageAlreadyPublished =>
      'Αυτό το μήνυμα έχει ήδη δημοσιευτεί.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Δεν ήταν δυνατή η δημοσίευση αυτού του μηνύματος';

  @override
  String get chatMessagePublishFailedBody =>
      'Κάτι πήγε στραβά. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get chatMessagePublishLimitTitle => 'Σιγά σιγά';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Μπορείτε να δημοσιεύσετε ξανά σε $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Δημοσιεύετε πολύ γρήγορα. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get chatMessageDeletePublished =>
      'Αυτό καταργεί επίσης τα αντίγραφα που στάλθηκαν στα κανάλια που παρακολουθούν αυτό το κανάλι.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Επεξεργασία δημοσιευμένου μηνύματος;';

  @override
  String get chatMessageEditPublishedBody =>
      'Αυτό ενημερώνει τα αντίγραφα που στάλθηκαν στα κανάλια που παρακολουθούν αυτό το κανάλι.';

  @override
  String get chatMessageEditPublishedSave => 'Αποθήκευση';

  @override
  String get chatMessageEditLimitTitle => 'Σιγά σιγά';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Μπορείτε να επεξεργαστείτε ξανά αυτό το δημοσιευμένο μήνυμα σε $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Επεξεργάζεστε αυτό το δημοσιευμένο μήνυμα πολύ γρήγορα. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get chatMessageOriginalDeleted => '[Το αρχικό μήνυμα διαγράφηκε]';

  @override
  String get userTagCommunity => 'Κοινότητα';

  @override
  String systemFollowAdd(String username, String source) {
    return 'Ο/Η $username όρισε αυτό το κανάλι να παρακολουθεί το $source. Τα μηνύματα που δημοσιεύονται εκεί θα εμφανίζονται εδώ.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return 'Ο/Η $username όρισε αυτό το κανάλι να παρακολουθεί το $source.';
  }

  @override
  String get publishNudgeNotSent => 'Δεν έχει σταλεί ακόμη στους ακολούθους.';

  @override
  String get publishNudgeHideForever => 'Να μην εμφανιστεί ξανά';

  @override
  String get publishNudgeDismiss => 'Παράβλεψη';

  @override
  String get channelSettingsFollowedChannels => 'Κανάλια που παρακολουθούνται';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Κανάλια ανακοινώσεων που παρακολουθεί αυτό το κανάλι. Διακόψτε την παρακολούθηση για να μη λαμβάνετε πλέον αντίγραφα.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Κανάλια ανακοινώσεων που παρακολουθούνται από κανάλια αυτής της κοινότητας.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Από $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Οι ενημερώσεις έχουν τεθεί σε παύση επειδή το κανάλι πηγής δεν είναι πλέον διαθέσιμο.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Διακοπή παρακολούθησης του $name;';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Αυτό το κανάλι θα σταματήσει να λαμβάνει αντίγραφα από εκείνο το κανάλι ανακοινώσεων.';

  @override
  String get channelSettingsUnfollow => 'Διακοπή παρακολούθησης';

  @override
  String get crosspostCommunityTitle => 'Κοινότητα';

  @override
  String get crosspostGoToCommunity => 'Μετάβαση στην κοινότητα';

  @override
  String get crosspostJoinCommunity => 'Συμμετοχή στην κοινότητα';

  @override
  String get crosspostSourceFailed =>
      'Δεν ήταν δυνατή η φόρτωση αυτής της κοινότητας. Δοκιμάστε ξανά σε λίγο.';

  @override
  String crosspostMembers(int count) {
    return '$count μέλη';
  }

  @override
  String crosspostOnline(int count) {
    return '$count σε σύνδεση';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count λεπτά',
      one: '$count λεπτό',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count δευτερόλεπτα',
      one: '$count δευτερόλεπτο',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Μη υποστηριζόμενος τύπος καναλιού';

  @override
  String get channelUnsupportedBody =>
      'Αυτή η έκδοση της εφαρμογής δεν υποστηρίζει αυτόν τον τύπο καναλιού.';

  @override
  String get channelDetailsUnsupportedChannel => 'Μη υποστηριζόμενο κανάλι';

  @override
  String get forumChannelTypeForum => 'Φόρουμ';

  @override
  String get forumChannelTypeForumDescription =>
      'Αναρτήσεις οργανωμένες ανά θέμα και ετικέτες';

  @override
  String get forumChannelTypeMedia => 'Πολυμέσα';

  @override
  String get forumChannelTypeMediaDescription =>
      'Αναρτήσεις με επίκεντρο εικόνες και βίντεο';

  @override
  String get forumNewPost => 'Νέα ανάρτηση';

  @override
  String get forumNewMediaPost => 'Νέα ανάρτηση πολυμέσων';

  @override
  String get forumSearchPosts => 'Αναζήτηση αναρτήσεων';

  @override
  String get forumViewOptions => 'Ταξινόμηση και προβολή';

  @override
  String get forumSearchIndexing =>
      'Η αναζήτηση προετοιμάζεται ακόμη για αυτήν την κοινότητα. Οι αναρτήσεις θα εμφανιστούν εδώ μόλις είναι έτοιμη.';

  @override
  String get forumNoPosts => 'Δεν υπάρχουν ακόμα αναρτήσεις';

  @override
  String get forumNoPostsHint => 'Ξεκινήστε πρώτοι μια συζήτηση εδώ.';

  @override
  String get forumNoSearchResults =>
      'Δεν βρέθηκαν αναρτήσεις που να ταιριάζουν με την αναζήτησή σας';

  @override
  String get forumNoSearchResultsHint =>
      'Δοκιμάστε διαφορετικές λέξεις ή καταργήστε το φίλτρο ετικετών.';

  @override
  String get forumCreateFirstPost => 'Δημιουργία της πρώτης ανάρτησης';

  @override
  String get forumOlderPosts => 'Παλαιότερες αναρτήσεις';

  @override
  String get forumPostsLoadFailed =>
      'Δεν ήταν δυνατή η φόρτωση των αναρτήσεων.';

  @override
  String get forumRetry => 'Δοκιμάστε ξανά';

  @override
  String get forumPostPinned => 'Καρφιτσωμένη';

  @override
  String get forumPostLocked => 'Κλειδωμένη';

  @override
  String get forumPostArchived => 'Αρχειοθετημένη';

  @override
  String get forumPostNewBadge => 'Νέα';

  @override
  String get forumPostStarterDeleted => 'Το αρχικό μήνυμα διαγράφηκε.';

  @override
  String get forumPostBlockedAuthor => 'Ανάρτηση από άτομο που έχετε μπλοκάρει';

  @override
  String get threadBlockedAuthor => 'Νήμα από άτομο που έχετε μπλοκάρει';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count νέα μηνύματα',
      one: '$count νέο μήνυμα',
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
  String get forumPostReact => 'Προσθήκη της προεπιλεγμένης αντίδρασης';

  @override
  String get forumOpenPost => 'Άνοιγμα ανάρτησης';

  @override
  String get forumEditTags => 'Επεξεργασία ετικετών';

  @override
  String get forumSaveTags => 'Αποθήκευση ετικετών';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Επιλέξτε έως $count ετικέτες.',
      one: 'Επιλέξτε έως $count ετικέτα.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Καρφίτσωμα ανάρτησης';

  @override
  String get forumUnpinPost => 'Αποκαρφίτσωμα ανάρτησης';

  @override
  String get forumMarkPostRead => 'Σήμανση ως αναγνωσμένου';

  @override
  String get forumReportPost => 'Αναφορά ανάρτησης';

  @override
  String get forumCopyPostLink => 'Αντιγραφή συνδέσμου';

  @override
  String get forumPostGuidelines => 'Οδηγίες ανάρτησης';

  @override
  String get forumGuidelinesPlaceholder =>
      'Πείτε στους χρήστες τι να αναρτούν εδώ και πώς.';

  @override
  String get forumPostTitle => 'Τίτλος';

  @override
  String get forumPostMessage => 'Μήνυμα';

  @override
  String get forumPostMessagePlaceholder =>
      'Γράψτε το πρώτο μήνυμα της ανάρτησής σας';

  @override
  String get forumPostMediaPlaceholder => 'Προσθήκη λεζάντας';

  @override
  String get forumPostTags => 'Ετικέτες';

  @override
  String get forumPostTagsRequired => 'Ετικέτες (υποχρεωτικές)';

  @override
  String get forumPostAddMedia => 'Προσθήκη πολυμέσων';

  @override
  String get forumPostAddFile => 'Προσθήκη αρχείου';

  @override
  String get forumPostRemoveAttachment => 'Κατάργηση συνημμένου';

  @override
  String get forumPostSubmit => 'Δημοσίευση';

  @override
  String get forumPostTitleRequired => 'Δώστε έναν τίτλο στην ανάρτησή σας.';

  @override
  String get forumPostMediaRequired =>
      'Προσθέστε τουλάχιστον μία εικόνα ή ένα βίντεο για να αναρτήσετε εδώ.';

  @override
  String get forumPostContentRequired =>
      'Γράψτε ένα μήνυμα ή προσθέστε ένα αρχείο.';

  @override
  String get forumSortLatestActivity => 'Πρόσφατη δραστηριότητα';

  @override
  String get forumSortCreationTime => 'Ημερομηνία δημοσίευσης';

  @override
  String get forumLayoutList => 'Προβολή λίστας';

  @override
  String get forumLayoutGallery => 'Προβολή συλλογής';

  @override
  String get forumNewPostsUnread =>
      'Ένδειξη μη αναγνωσμένων για νέες αναρτήσεις';

  @override
  String get forumNewPostsUnreadDescription =>
      'Σήμανση αυτού του καναλιού ως μη αναγνωσμένου όταν κάποιος δημιουργεί ανάρτηση.';

  @override
  String get forumPostSlowmode => 'Αργή λειτουργία αναρτήσεων';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Αναμονή μεταξύ της δημιουργίας αναρτήσεων. Όσοι έχουν το δικαίωμα \"$bypassSlowmodePermissionLabel\" μπορούν να την παρακάμψουν.';
  }

  @override
  String get forumMessageSlowmode =>
      'Αργή λειτουργία μηνυμάτων στις αναρτήσεις';

  @override
  String get forumMessageSlowmodeDescription =>
      'Αργή λειτουργία που εφαρμόζεται στα μηνύματα των νέων αναρτήσεων.';

  @override
  String get forumDefaultAutoArchive => 'Απόκρυψη μετά από αδράνεια';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Οι νέες αναρτήσεις αρχειοθετούνται μετά από τόσο διάστημα χωρίς δραστηριότητα.';

  @override
  String get forumDefaultReaction => 'Προεπιλεγμένη αντίδραση';

  @override
  String get forumSetDefaultReaction => 'Επιλέξτε ένα emoji';

  @override
  String get forumChangeDefaultReaction => 'Αλλαγή';

  @override
  String get forumRemoveDefaultReaction => 'Αφαίρεση';

  @override
  String get forumDefaultSortOrder => 'Προεπιλεγμένη ταξινόμηση';

  @override
  String get forumDefaultLayout => 'Προεπιλεγμένη διάταξη';

  @override
  String get forumTagMatchSetting => 'Φίλτρο ετικετών';

  @override
  String get forumTagMatchSome =>
      'Αντιστοίχιση οποιασδήποτε επιλεγμένης ετικέτας';

  @override
  String get forumTagMatchAll => 'Αντιστοίχιση όλων των επιλεγμένων ετικετών';

  @override
  String get forumRequireTag => 'Υποχρεωτικές ετικέτες';

  @override
  String get forumRequireTagDescription =>
      'Οι χρήστες πρέπει να επιλέξουν τουλάχιστον μία ετικέτα όταν δημιουργούν ανάρτηση.';

  @override
  String get forumHideMediaDownloads => 'Απόκρυψη επιλογών λήψης πολυμέσων';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Απόκρυψη των επιλογών λήψης, ανοίγματος στο πρόγραμμα περιήγησης και αντιγραφής συνδέσμου για εικόνες και βίντεο στις αναρτήσεις.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Ετικέτες ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Οι ετικέτες βοηθούν τους χρήστες να βρίσκουν και να φιλτράρουν αναρτήσεις. Μόνο οι συντονιστές μπορούν να εφαρμόσουν ελεγχόμενες ετικέτες.';

  @override
  String get forumCreateTag => 'Δημιουργία ετικέτας';

  @override
  String get forumEditTag => 'Επεξεργασία ετικέτας';

  @override
  String get forumSaveTag => 'Αποθήκευση ετικέτας';

  @override
  String get forumDeleteTag => 'Διαγραφή ετικέτας';

  @override
  String get forumTagName => 'Όνομα ετικέτας';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Κατάργηση emoji';

  @override
  String get forumTagModerated =>
      'Μόνο οι συντονιστές μπορούν να την εφαρμόσουν';

  @override
  String get forumTagModeratedDescription =>
      'Μόνο τα μέλη που μπορούν να διαχειρίζονται νήματα μπορούν να εφαρμόσουν ή να καταργήσουν αυτήν την ετικέτα.';

  @override
  String get forumTagModeratedBadge => 'Ελεγχόμενη';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Μπορείτε να αναρτήσετε ξανά σε $seconds δευτερόλεπτα.',
      one: 'Μπορείτε να αναρτήσετε ξανά σε $seconds δευτερόλεπτο.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Έναρξη σε λειτουργία P2P;';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Ο ήχος και το βίντεο μεταδίδονται απευθείας μεταξύ των συμμετεχόντων, με μικρότερη καθυστέρηση. Οι άλλοι συμμετέχοντες μπορούν να δουν τη διεύθυνση IP σας. Μπορούν να συμμετάσχουν έως $maxParticipants άτομα. Όποιος δεν μπορεί να συνδεθεί απευθείας δεν μπορεί να συμμετάσχει μέχρι κάποιος να αλλάξει σε τυπική κλήση.';
  }

  @override
  String get voiceP2pStartConfirm => 'Έναρξη σε λειτουργία P2P';

  @override
  String get voiceP2pStartStandard => 'Έναρξη τυπικής κλήσης';

  @override
  String get voiceP2pJoinTitle => 'Συμμετοχή σε κλήση P2P;';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Αυτή η κλήση συνδέει τους συμμετέχοντες απευθείας. Οι άλλοι συμμετέχοντες μπορούν να δουν τη διεύθυνση IP σας. Μπορούν να συμμετάσχουν έως $maxParticipants άτομα. Αν δεν μπορείτε να συνδεθείτε απευθείας, δεν μπορείτε να συμμετάσχετε μέχρι κάποιος να αλλάξει σε τυπική κλήση.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Αυτό το κανάλι επιτρέπει μόνο κλήσεις P2P. Οι συμμετέχοντες συνδέονται απευθείας και μπορούν να δουν τη διεύθυνση IP σας. Μπορούν να συμμετάσχουν έως $maxParticipants άτομα. Αν δεν μπορείτε να συνδεθείτε απευθείας, δεν μπορείτε να συμμετάσχετε.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Συμμετοχή';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Να μη γίνει ξανά ερώτηση, αποδοχή πάντα';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Πάντα αποδοχή συμμετοχής σε κλήσεις P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Συμμετοχή σε κλήσεις P2P χωρίς ερώτηση. Οι άλλοι συμμετέχοντες μπορούν να δουν τη διεύθυνση IP σας.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Απευθείας σύνδεση. Τα πολυμέσα κρυπτογραφούνται μεταξύ των συμμετεχόντων.';

  @override
  String get voiceP2pSwitchToStandard => 'Μετάβαση σε τυπική κλήση';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Όλοι στην κλήση μεταφέρονται σε τυπική κλήση μέσω του διακομιστή.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Δεν ήταν δυνατή η απευθείας σύνδεση. Αποχωρήστε από την κλήση ή μεταφέρετε όλους σε τυπική κλήση.';

  @override
  String get voiceP2pUnavailableError =>
      'Οι κλήσεις P2P δεν είναι διαθέσιμες αυτήν τη στιγμή.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Αυτή η κλήση είναι P2P και χρειάζεται τη συναίνεσή σας για να συμμετάσχετε.';

  @override
  String get voiceChannelFullError => 'Αυτή η κλήση είναι πλήρης.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Η κοινή χρήση οθόνης από αυτήν τη συσκευή δεν είναι διαθέσιμη σε κλήσεις P2P.';

  @override
  String get channelMenuJoinP2p => 'Έναρξη κλήσης P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'Μόνο κλήσεις P2P';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Οι συμμετέχοντες συνδέονται απευθείας και μπορούν να δουν ο ένας τη διεύθυνση IP του άλλου. Όλοι πρέπει να συμφωνήσουν πριν συμμετάσχουν. Μπορούν να συμμετάσχουν έως $maxParticipants άτομα.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Δεν είναι δυνατή η απευθείας σύνδεση με $name';
  }

  @override
  String get favoritesRenameCategory => 'Μετονομασία κατηγορίας';

  @override
  String get friendAcceptFailedTitle =>
      'Δεν ήταν δυνατή η αποδοχή του αιτήματος φιλίας';

  @override
  String get friendAcceptUnavailable =>
      'Αυτό το αίτημα φιλίας δεν είναι πλέον διαθέσιμο. Ανανεώστε και δοκιμάστε ξανά.';

  @override
  String get friendAcceptClaimToAccept =>
      'Ολοκληρώστε την εγγραφή σας για να αποδεχτείτε αιτήματα φιλίας.';

  @override
  String get friendAcceptFailedMessage =>
      'Δεν ήταν δυνατή η αποδοχή του αιτήματος φιλίας. Δοκιμάστε ξανά.';

  @override
  String get friendCancelFailedTitle =>
      'Δεν ήταν δυνατή η ακύρωση του αιτήματος φιλίας';

  @override
  String get friendIgnoreFailedTitle =>
      'Δεν ήταν δυνατή η παράβλεψη του αιτήματος φιλίας';

  @override
  String get friendIgnoreFailedMessage =>
      'Δεν ήταν δυνατή η παράβλεψη του αιτήματος φιλίας. Δοκιμάστε ξανά.';

  @override
  String get friendRemoveFailedTitle => 'Δεν ήταν δυνατή η κατάργηση του φίλου';

  @override
  String get friendRemoveFailedMessage =>
      'Δεν ήταν δυνατή η κατάργηση αυτού του φίλου. Δοκιμάστε ξανά.';

  @override
  String get userBlockFailedTitle =>
      'Δεν ήταν δυνατό το μπλοκάρισμα του χρήστη';

  @override
  String get userBlockSystemAccount =>
      'Αυτός ο λογαριασμός δεν μπορεί να μπλοκαριστεί.';

  @override
  String get userBlockFailedMessage =>
      'Δεν ήταν δυνατό το μπλοκάρισμα αυτού του χρήστη. Δοκιμάστε ξανά.';

  @override
  String get userUnblockFailedTitle =>
      'Δεν ήταν δυνατό το ξεμπλοκάρισμα του χρήστη';

  @override
  String get userUnblockFailedMessage =>
      'Δεν ήταν δυνατό το ξεμπλοκάρισμα αυτού του χρήστη. Δοκιμάστε ξανά.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Ακύρωση του αιτήματος φιλίας προς τον/την $userName;';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Κάτι πήγε στραβά';

  @override
  String get errorUnexpectedTryAgain =>
      'Παρουσιάστηκε μη αναμενόμενο σφάλμα. Δοκιμάστε ξανά.';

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
  String get errorMessagingPausedTitle => 'Η αποστολή μηνυμάτων είναι σε παύση';

  @override
  String get errorMessagingPausedMessage =>
      'Η αποστολή μηνυμάτων από τον λογαριασμό σας είναι σε παύση. Ελέγξτε το email σας: ένα γρήγορο βήμα αρκεί για να συνεχίσετε.';

  @override
  String get errorFeatureDisabledTitle =>
      'Η λειτουργία έχει απενεργοποιηθεί προσωρινά';

  @override
  String get errorFeatureDisabledMessage =>
      'Αυτή η λειτουργία έχει τεθεί σε παύση. Δοκιμάστε ξανά αργότερα.';

  @override
  String get dmErrorStartConversationTitle =>
      'Δεν ήταν δυνατή η έναρξη αυτής της συνομιλίας';

  @override
  String get dmErrorCannotMessageMessage =>
      'Ενδέχεται να μην δέχονται μηνύματα από εσάς ή να μην έχετε πλέον κοινή κοινότητα.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Αυτός ο χρήστης δεν υπάρχει πλέον. Ανανεώστε και δοκιμάστε ξανά.';

  @override
  String get dmErrorClaimMessage =>
      'Πρέπει να διεκδικήσετε τον λογαριασμό σας πριν ξεκινήσετε μια απευθείας συνομιλία.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Πρέπει να επαληθεύσετε τη διεύθυνση email σας πριν ξεκινήσετε μια απευθείας συνομιλία.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Αυτή η ομάδα έχει πάρα πολλά άτομα';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Έχετε προσθέσει περισσότερα άτομα από όσα επιτρέπει μια ομαδική συνομιλία. Αφαιρέστε μερικά και δοκιμάστε ξανά.';

  @override
  String get dmErrorMaxGroupDmsTitle =>
      'Έχετε φτάσει το όριο ομαδικών συνομιλιών';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Εσείς ή κάποιος από όσους προσθέτετε έχει ήδη φτάσει τον μέγιστο αριθμό ανοιχτών ομαδικών συνομιλιών. Αποχωρήστε από μία και δοκιμάστε ξανά.';

  @override
  String get groupDmAddFailedTitle => 'Δεν ήταν δυνατή η προσθήκη στην ομάδα';

  @override
  String get groupDmInviteFailedTitle =>
      'Δεν ήταν δυνατή η δημιουργία συνδέσμου πρόσκλησης';

  @override
  String get dmCloseFailedTitle => 'Δεν ήταν δυνατό το κλείσιμο του DM';

  @override
  String get groupDmLeaveFailedTitle =>
      'Δεν ήταν δυνατή η αποχώρηση από την ομάδα';

  @override
  String get inviteJoinFailedTitle =>
      'Δεν ήταν δυνατή η είσοδος στην κοινότητα';

  @override
  String get inviteErrorPausedMessage =>
      'Οι διαχειριστές έχουν θέσει σε παύση τις προσκλήσεις — δεν μπορείτε να συμμετάσχετε αυτήν τη στιγμή.';

  @override
  String get inviteErrorAtCapacityTitle => 'Η κοινότητα είναι πλήρης';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Αυτή η κοινότητα έχει φτάσει το μέγιστο όριο μελών της και δεν δέχεται νέα μέλη αυτή τη στιγμή.';

  @override
  String get inviteErrorPresenceTitle => 'Απαιτείται ενεργή σύνδεση';

  @override
  String get inviteErrorPresenceMessage =>
      'Οι προσωρινές προσκλήσεις απαιτούν ζωντανή σύνδεση. Ελέγξτε τη δική σας και δοκιμάστε ξανά.';

  @override
  String get inviteErrorBannedTitle => 'Έχετε αποκλειστεί';

  @override
  String get inviteErrorBannedMessage =>
      'Έχετε αποκλειστεί από αυτήν την κοινότητα και δεν μπορείτε να συμμετάσχετε.';

  @override
  String get inviteErrorIpBannedTitle => 'Η IP σας έχει αποκλειστεί';

  @override
  String get inviteErrorIpBannedMessage =>
      'Η διεύθυνση IP σας έχει αποκλειστεί από αυτήν την κοινότητα και δεν μπορείτε να συμμετάσχετε.';

  @override
  String get inviteErrorClaimTitle => 'Απαιτείται επαλήθευση λογαριασμού';

  @override
  String get inviteErrorClaimMessage =>
      'Προσθέστε πρώτα ένα email και έναν κωδικό πρόσβασης στον λογαριασμό σας.';

  @override
  String get leaveCommunityFailedTitle =>
      'Αποτυχία αποχώρησης από την κοινότητα';

  @override
  String get leaveCommunityFailedMessage =>
      'Δεν ήταν δυνατή η αποχώρηση αυτή τη στιγμή. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get chatSendFailedTitle => 'Το μήνυμά σας δεν στάλθηκε';

  @override
  String get chatSendFailedMessage =>
      'Δοκιμάστε να στείλετε ξανά το μήνυμά σας.';

  @override
  String get chatSendTooQuickTitle => 'Στέλνετε μηνύματα πολύ γρήγορα';

  @override
  String get chatRateLimitedMessage =>
      'Πιο αργά — περιμένετε μια στιγμή πριν προσπαθήσετε ξανά.';

  @override
  String get chatMatureContentTitle =>
      'Το περιεχόμενο ενηλίκων δεν επιτρέπεται';

  @override
  String get chatMatureContentGuildMessage =>
      'Αυτό το κανάλι δεν έχει επισημανθεί για περιεχόμενο ενηλίκων. Το περιεχόμενο ενηλίκων μπορεί να σταλεί μόνο σε κανάλια που έχουν επισημανθεί ως τέτοια. Ζητήστε από έναν συντονιστή να ενημερώσει αυτό το κανάλι, εάν είναι απαραίτητο.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Εσείς ή το άτομο με το οποίο στέλνετε μήνυμα έχετε επιλέξει να αποκλείσετε ευαίσθητα μέσα σε απευθείας μηνύματα. Ο καθένας από εσάς μπορεί να αλλάξει αυτήν τη ρύθμιση στο $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Αυτή η ομάδα δεν έχει επισημανθεί για περιεχόμενο για ενήλικες. Ο ιδιοκτήτης της ομάδας μπορεί να ενεργοποιήσει το \"Περιεχόμενο για ενήλικες\" στις ρυθμίσεις της ομάδας, εάν όλοι στην ομάδα είναι 18 ετών και άνω.';

  @override
  String get chatFileTooLargeTitle => 'Το αρχείο είναι πολύ μεγάλο';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Ένα ή περισσότερα αρχεία που προσπαθείτε να ανεβάσετε υπερβαίνουν το μέγιστο επιτρεπόμενο μέγεθος των $maxSize ανά αρχείο.';
  }

  @override
  String get chatHeavyTitle => 'Πω πω, βαρύ πράγμα';

  @override
  String get chatReactionsHeavyMessage =>
      'Αυτό είναι ένα αρκετά βαρύ μήνυμα. Πρέπει να αφαιρεθούν κάποιες αντιδράσεις για να μπορέσετε να προσθέσετε κι άλλες.';

  @override
  String get chatReactionTimedOut =>
      'Δεν μπορείτε να προσθέσετε νέες αντιδράσεις όσο βρίσκεστε σε προσωρινό περιορισμό.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αρχεία',
      one: '$count αρχείο',
    );
    return 'Μπορείτε να μεταφορτώσετε μόνο $_temp0 τη φορά. Δοκιμάστε ξανά με λιγότερα αρχεία.';
  }

  @override
  String get chatEditTooQuickTitle => 'Επεξεργάζεστε μηνύματα πολύ γρήγορα';

  @override
  String get chatEditFailedMessage =>
      'Δοκιμάστε να επεξεργαστείτε ξανά το μήνυμά σας.';

  @override
  String get chatDeleteTooQuickTitle => 'Διαγράφετε μηνύματα πολύ γρήγορα';

  @override
  String get chatDeleteTooQuickMessage =>
      'Περιμένετε λίγο πριν διαγράψετε κι άλλα μηνύματα.';

  @override
  String get chatDeleteFailedTitle =>
      'Δεν ήταν δυνατή η διαγραφή του μηνύματος';

  @override
  String get chatDeleteFailedMessage =>
      'Δοκιμάστε να διαγράψετε ξανά αυτό το μήνυμα.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Δεν ήταν δυνατή η διαγραφή του συνημμένου';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Δοκιμάστε ξανά να διαγράψετε αυτό το συνημμένο.';

  @override
  String get chatAltTextFailedTitle =>
      'Δεν ήταν δυνατή η ενημέρωση του εναλλακτικού κειμένου';

  @override
  String get chatAltTextUnknownMessage => 'Αυτό το μήνυμα δεν υπάρχει πλέον.';

  @override
  String get chatAltTextNoPermission =>
      'Δεν μπορείτε να επεξεργαστείτε αυτό το μήνυμα.';

  @override
  String get chatAltTextUnavailable =>
      'Η επεξεργασία είναι προσωρινά μη διαθέσιμη. Δοκιμάστε ξανά αργότερα.';

  @override
  String get chatAltTextFailedMessage =>
      'Δεν ήταν δυνατή η ενημέρωση του εναλλακτικού κειμένου. Δοκιμάστε ξανά.';

  @override
  String get chatPinFailedTitle => 'Αποτυχία καρφιτσώματος μηνύματος';

  @override
  String get chatUnpinFailedTitle =>
      'Αποτυχία κατάργησης καρφιτσώματος μηνύματος';

  @override
  String get chatPinFailedMessage =>
      'Κάτι πήγε στραβά. Δοκιμάστε ξανά αργότερα.';

  @override
  String get chatPinBlockedMessage =>
      'Δεν μπορείτε να αλληλεπιδράσετε με αυτόν τον χρήστη αυτήν τη στιγμή.';

  @override
  String get bookmarkLimitTitle => 'Έχετε φτάσει το όριο σελιδοδεικτών';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σελιδοδείκτες',
      one: '$count σελιδοδείκτη',
    );
    return 'Έχετε $_temp0. Καταργήστε έναν για να προσθέσετε άλλον.';
  }

  @override
  String get savedMediaLimitTitle => 'Φτάσατε το όριο αποθηκευμένων πολυμέσων';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αποθηκευμένων πολυμέσων',
      one: '$count αποθηκευμένου πολυμέσου',
    );
    return 'Έχετε φτάσει το όριο των $_temp0. Καταργήστε ένα για να προσθέσετε άλλο.';
  }

  @override
  String get errorContentBlockedTitle => 'Το περιεχόμενο αποκλείστηκε';

  @override
  String get errorContentBlockedMessage =>
      'Η ενέργειά σας δεν ολοκληρώθηκε επειδή επισημάνθηκε από τα συστήματα ασφαλείας μας. Αν πιστεύετε ότι πρόκειται για λάθος, επικοινωνήστε με την υποστήριξη.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Η ενέργειά σας δεν ολοκληρώθηκε επειδή επισημάνθηκε από τα συστήματα ασφαλείας μας. Αν πιστεύετε ότι πρόκειται για λάθος, επικοινωνήστε με τους διαχειριστές αυτής της παρουσίας.';

  @override
  String get channelDeletedToast => 'Το κανάλι διαγράφηκε';

  @override
  String get categoryDeletedToast => 'Η κατηγορία διαγράφηκε';

  @override
  String get channelDeleteNoPermissionTitle => 'Δεν μπορείτε να το διαγράψετε';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Δεν έχετε δικαίωμα να διαγράψετε αυτό το κανάλι.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Δεν έχετε δικαίωμα να διαγράψετε αυτήν την κατηγορία.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Έχει ήδη διαγραφεί';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Αυτό το κανάλι δεν υπάρχει πλέον. Ενδέχεται να έχει ήδη διαγραφεί.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Αυτή η κατηγορία δεν υπάρχει πλέον. Ενδέχεται να έχει ήδη διαγραφεί.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Δεν ήταν δυνατή η διαγραφή αυτού του καναλιού';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Δεν ήταν δυνατή η διαγραφή αυτής της κατηγορίας';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Δεν ήταν δυνατή η ενημέρωση των δικαιωμάτων καναλιού';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Δεν ήταν δυνατή η αποθήκευση των ρυθμίσεων του καναλιού';

  @override
  String get emojiSlotsFullTitle => 'Δεν υπάρχουν διαθέσιμες θέσεις για emoji';

  @override
  String get stickerSlotsFullTitle =>
      'Δεν υπάρχουν διαθέσιμες θέσεις αυτοκόλλητων';

  @override
  String get emojiSomeFailedMessage =>
      'Ελέγξτε αυτά τα αρχεία και δοκιμάστε ξανά με μικρότερες ή απλούστερες εικόνες.';

  @override
  String get emojiNameInvalidCharacters =>
      'Τα ονόματα emoji μπορούν να περιέχουν μόνο γράμματα, αριθμούς και κάτω παύλες.';

  @override
  String get emojiErrorGoneTitle => 'Αυτό το emoji δεν υπάρχει πλέον';

  @override
  String get emojiRenameGoneMessage =>
      'Ενδέχεται να έχει διαγραφεί. Το όνομα επανήλθε σε αυτό που ήταν πριν.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Δεν μπορείτε να μετονομάσετε αυτό το emoji';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Δεν έχετε δικαίωμα να μετονομάσετε αυτό το emoji. Το όνομα επανήλθε στο προηγούμενο.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Παρακαλώ περιμένετε λίγο και δοκιμάστε να μετονομάσετε ξανά.';

  @override
  String get emojiRenameFailedMessage =>
      'Το όνομα επανήλθε σε αυτό που ήταν πριν. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get emojiDeleteGoneMessage => 'Φαίνεται ότι έχει ήδη διαγραφεί.';

  @override
  String get emojiDeleteNoPermissionTitle =>
      'Δεν μπορείτε να διαγράψετε αυτό το emoji';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Δεν έχετε δικαίωμα να διαγράψετε αυτό το emoji.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Παρακαλώ περιμένετε λίγο και δοκιμάστε να διαγράψετε ξανά.';

  @override
  String get stickerTooLargeTitle => 'Το αυτοκόλλητο είναι πολύ μεγάλο';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Η υπηρεσία μεταφόρτωσης απέρριψε αυτό το αυτοκόλλητο επειδή είναι μεγαλύτερο από $maxSize. Δοκιμάστε ένα μικρότερο αρχείο, μια πιο απλή εικόνα ή μια πιο σύντομη κινούμενη εικόνα.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Κάτι πήγε στραβά κατά την προετοιμασία αυτού του αυτοκόλλητου. Δοκιμάστε άλλο αρχείο ή δοκιμάστε ξανά σε λίγο.';

  @override
  String get stickerUpdateFailedTitle =>
      'Δεν ήταν δυνατή η ενημέρωση αυτού του αυτοκόλλητου';

  @override
  String get moderationTimeoutFailed =>
      'Αποτυχία επιβολής προσωρινού περιορισμού στο μέλος. Δοκιμάστε ξανά.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Αποτυχία κατάργησης προσωρινού περιορισμού. Δοκιμάστε ξανά.';

  @override
  String get moderationKickFailed =>
      'Αποτυχία αποβολής μέλους. Δοκιμάστε ξανά.';

  @override
  String get moderationBanFailed =>
      'Αποτυχία αποκλεισμού μέλους. Δοκιμάστε ξανά.';

  @override
  String get transferOwnershipFailedTitle => 'Αποτυχία μεταβίβασης ιδιοκτησίας';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Δεν ήταν δυνατή η μεταφορά της ιδιοκτησίας στον/στην $username αυτήν τη στιγμή.';
  }

  @override
  String get revokeBanFailedTitle =>
      'Δεν ήταν δυνατή η ανάκληση του αποκλεισμού';

  @override
  String get voiceModerationNoPermissionTitle =>
      'Δεν μπορείτε να το κάνετε αυτό';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Δεν έχετε δικαίωμα να το κάνετε αυτό σε αυτό το μέλος.';

  @override
  String get voiceModerationLeftTitle => 'Αποχώρησε από την κλήση';

  @override
  String get voiceModerationLeftMessage =>
      'Αυτό το μέλος δεν είναι πλέον συνδεδεμένο στη φωνητική συνομιλία.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Το μέλος δεν βρέθηκε';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Αυτό το μέλος δεν είναι πλέον στην κοινότητα. Ανανεώστε και δοκιμάστε ξανά.';

  @override
  String get voiceJoinTimedOut =>
      'Δεν μπορείτε να μπείτε όσο βρίσκεστε σε προσωρινό περιορισμό.';

  @override
  String get voiceJoinClaimAccount =>
      'Διεκδικήστε τον λογαριασμό σας για να μπείτε σε αυτό το φωνητικό κανάλι.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Διεκδικήστε τον λογαριασμό σας για να ξεκινήσετε ή να συμμετάσχετε σε κλήσεις 1:1.';

  @override
  String get voiceJoinUserLimit =>
      'Αυτό το φωνητικό κανάλι έχει φτάσει το όριο χρηστών του. Δοκιμάστε ξανά αργότερα ή μπείτε σε ένα διαφορετικό κανάλι.';

  @override
  String get voiceJoinConnectionLimit =>
      'Έχετε φτάσει το όριο σύνδεσης αυτού του φωνητικού καναλιού.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Αυτό το φωνητικό κανάλι δεν είναι πλέον διαθέσιμο.';

  @override
  String get avatarUploadFailedTitle =>
      'Δεν ήταν δυνατή η μεταφόρτωση της εικόνας προφίλ';

  @override
  String get bannerUploadFailedTitle =>
      'Δεν ήταν δυνατή η μεταφόρτωση του banner';

  @override
  String get animatedImageUseStatic =>
      'Μεταφορτώστε μια στατική εικόνα αντί γι\' αυτήν.';

  @override
  String get passkeyDeleteFailedTitle =>
      'Δεν ήταν δυνατή η διαγραφή του κλειδιού πρόσβασης';

  @override
  String get premiumPaymentsUnavailableTitle =>
      'Οι πληρωμές δεν είναι διαθέσιμες';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Οι πληρωμές είναι προσωρινά μη διαθέσιμες. Παρακαλούμε δοκιμάστε ξανά σε λίγο.';

  @override
  String get premiumNoSubscriptionTitle => 'Δεν υπάρχει ενεργή συνδρομή';

  @override
  String get premiumNoSubscriptionMessage =>
      'Δεν βρέθηκε ενεργή συνδρομή σε αυτόν τον λογαριασμό. Ανανεώστε και δοκιμάστε ξανά.';

  @override
  String get premiumAlreadyCancelingTitle => 'Έχει ήδη οριστεί για ακύρωση';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Η συνδρομή σας έχει ήδη οριστεί να ακυρωθεί στο τέλος της περιόδου χρέωσής σας.';

  @override
  String get premiumNotCancelingTitle =>
      'Η συνδρομή δεν έχει προγραμματιστεί για ακύρωση';

  @override
  String get premiumNotCancelingMessage =>
      'Η συνδρομή σας δεν έχει οριστεί για ακύρωση, επομένως δεν υπάρχει κάτι για επανενεργοποίηση.';

  @override
  String get premiumCancelFailedTitle =>
      'Δεν ήταν δυνατή η ακύρωση της συνδρομής σας';

  @override
  String get premiumCancelFailedMessage =>
      'Κάτι πήγε στραβά κατά την ακύρωση της συνδρομής σας. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get premiumReactivateFailedTitle =>
      'Δεν ήταν δυνατή η επανενεργοποίηση της συνδρομής σας';

  @override
  String get premiumReactivateFailedMessage =>
      'Κάτι πήγε στραβά κατά την επανενεργοποίηση της συνδρομής σας. Δοκιμάστε ξανά σε λίγο.';

  @override
  String get premiumRefundConfirmTitle =>
      'Επιστροφή χρημάτων για την πιο πρόσφατη αγορά σας;';

  @override
  String get premiumRefundConfirmBody =>
      'Αυτό επιστρέφει τα χρήματα του πιο πρόσφατου τιμολογίου σας και ακυρώνει τυχόν σχετική συνδρομή. Δεν θα μπορείτε να κάνετε ξανά επιστροφή χρημάτων μόνοι σας για 30 ημέρες.';

  @override
  String get premiumRefundConfirm => 'Επιστροφή χρημάτων αγοράς';

  @override
  String get premiumRefundIssuedToast =>
      'Η επιστροφή χρημάτων εκδόθηκε. Ενδέχεται να χρειαστούν μερικές εργάσιμες ημέρες για να εμφανιστεί.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Εκτός του παραθύρου επιστροφής χρημάτων';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Η πιο πρόσφατη αγορά σας δεν είναι πλέον εντός του παραθύρου επιστροφής χρημάτων. Επικοινωνήστε με την υποστήριξη για θέματα χρέωσης.';

  @override
  String get premiumRefundCooldownTitle =>
      'Έχετε κάνει πρόσφατα επιστροφή χρημάτων';

  @override
  String get premiumRefundCooldownMessage =>
      'Έχετε ήδη χρησιμοποιήσει πρόσφατα μια αυτόματη επιστροφή χρημάτων. Μπορείτε να ζητήσετε ξανά επιστροφή χρημάτων μόλις λήξει η περίοδος αναμονής.';

  @override
  String get premiumRefundNothingTitle =>
      'Δεν υπάρχει τίποτα για επιστροφή χρημάτων';

  @override
  String get premiumRefundNothingMessage =>
      'Δεν μπορέσαμε να βρούμε μια πρόσφατη αγορά για επιστροφή χρημάτων σε αυτόν τον λογαριασμό.';

  @override
  String get premiumRefundFailedTitle =>
      'Δεν ήταν δυνατή η επιστροφή χρημάτων για αυτήν την αγορά';

  @override
  String get premiumRefundFailedMessage =>
      'Κάτι πήγε στραβά κατά την έκδοση της επιστροφής χρημάτων σας. Επικοινωνήστε με την υποστήριξη αν αυτό συνεχιστεί.';

  @override
  String get premiumVerifyEmailTitle => 'Επαληθεύστε πρώτα το email σας';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Πρέπει να επαληθεύσετε το email σας πριν μπορέσετε να αγοράσετε το $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle =>
      'Η ολοκλήρωση αγοράς δεν είναι διαθέσιμη';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Η ολοκλήρωση αγοράς έχει αποκλειστεί για αυτόν τον λογαριασμό. Επικοινωνήστε με το $supportEmail εάν χρειάζεστε βοήθεια.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Η ολοκλήρωση αγοράς έχει αποκλειστεί για αυτόν τον λογαριασμό.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Δεν είναι δυνατή η σύνδεση με το $domain. Ελέγξτε τη σύνδεσή σας στο διαδίκτυο και δοκιμάστε ξανά.';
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
