// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MyVolunteer';

  @override
  String get welcomeVolunteer => 'Welcome volunteer';

  @override
  String get programs => 'Programs';

  @override
  String get activities => 'Activities';

  @override
  String get settings => 'Settings';

  @override
  String get logout => 'Log out';

  @override
  String get login => 'Sign in';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get enter => 'Enter';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get enterButton => 'Enter';

  @override
  String get noAccountHint =>
      'Don\'t have an account? Ask your management lead to create one for you.';

  @override
  String get errorEnterEmail => 'Enter your email';

  @override
  String get errorInvalidEmail => 'Invalid email';

  @override
  String get errorEnterPassword => 'Enter your password';

  @override
  String get errorMinPassword => '6 characters minimum';

  @override
  String get errorUserNotFound => 'No account exists with that email.';

  @override
  String get errorWrongPassword => 'Incorrect email or password.';

  @override
  String get errorUserDisabled => 'This account has been disabled.';

  @override
  String get errorUnexpected =>
      'An unexpected error occurred. Please try again.';

  @override
  String get notifications => 'Notifications';

  @override
  String get about => 'About';

  @override
  String get createUser => 'Create user';

  @override
  String get defaultUserName => 'username';

  @override
  String get accountSection => 'Account';

  @override
  String get nameLabel => 'Name';

  @override
  String get changeNameTitle => 'Change name';

  @override
  String get roleLabel => 'Role';

  @override
  String get roleJefeGestion => 'Management lead';

  @override
  String get roleCoordinador => 'Coordinator';

  @override
  String get roleVoluntario => 'Volunteer';

  @override
  String get preferencesSection => 'Preferences';

  @override
  String get notificationsEnabledLabel => 'Enabled';

  @override
  String get notificationsDisabledLabel => 'Disabled';

  @override
  String get languageLabel => 'Language';

  @override
  String get selectLanguageTitle => 'Select a language';

  @override
  String get appSection => 'Application';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get saveButton => 'Save';

  @override
  String get logoutConfirmTitle => 'Log out';

  @override
  String get logoutConfirmContent => 'Are you sure you want to log out?';

  @override
  String get retryButton => 'Retry';

  @override
  String get errorLoadProfile =>
      'Could not load your information. Please try again.';

  @override
  String get profileNotFound => 'Your profile was not found in the database.';

  @override
  String get nameUpdatedMessage => 'Name updated.';

  @override
  String get connectionSlowMessage =>
      'The connection is taking longer than usual. Check your internet and try again.';

  @override
  String get errorUpdateNameMessage => 'Could not update the name.';

  @override
  String get newActivityButton => 'New activity';

  @override
  String get noDateLabel => 'No date';

  @override
  String get enrolledSuccessMessage => 'You successfully enrolled!';

  @override
  String get enrollmentCancelledMessage => 'Enrollment cancelled.';

  @override
  String get errorCancelEnrollment => 'Could not cancel the enrollment.';

  @override
  String get deleteActivityTitle => 'Delete activity';

  @override
  String deleteActivityContent(String nombre) {
    return 'Are you sure you want to delete \"$nombre\"? This action cannot be undone.';
  }

  @override
  String get deleteButton => 'Delete';

  @override
  String get activityDeletedMessage => 'Activity deleted.';

  @override
  String get errorDeleteActivity => 'Could not delete the activity.';

  @override
  String errorOccurred(String error) {
    return 'An error occurred: $error';
  }

  @override
  String get noActivitiesAvailable => 'No activities available at the moment.';

  @override
  String slotsLabel(int current, int max) {
    return 'Slots: $current/$max';
  }

  @override
  String get cancelEnrollmentButton => 'Cancel enrollment';

  @override
  String get enrollButton => 'Enroll';

  @override
  String get noSlotsButton => 'No slots';

  @override
  String errorGeneric(String code) {
    return 'Error: $code';
  }

  @override
  String get pendingFeature => 'Pending feature';
}
