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
  String get activityNameLabel => 'Activity name';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get locationLabel => 'Location';

  @override
  String get programIdLabel => 'Program ID';

  @override
  String get programIdHelper =>
      'Replace this with a picker once you have the Program model';

  @override
  String get maxCapacityLabel => 'Maximum capacity';

  @override
  String get selectDateTimeLabel => 'Select date and time';

  @override
  String dateTimeSelectedLabel(String fecha) {
    return 'Date: $fecha';
  }

  @override
  String get errorSelectDate => 'Select the date and time of the activity.';

  @override
  String get errorIdentifyUser => 'Could not identify the current user.';

  @override
  String get errorCreateActivity =>
      'Could not create the activity. Please try again.';

  @override
  String get errorEnterName => 'Enter a name';

  @override
  String get errorEnterProgram => 'Enter the program';

  @override
  String get errorEnterValidNumber => 'Enter a number greater than 0';

  @override
  String get createActivityButton => 'Create activity';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get temporaryPasswordLabel => 'Temporary password';

  @override
  String get temporaryPasswordHelper =>
      'The user will be able to change it later';

  @override
  String get phoneOptionalLabel => 'Phone (optional)';

  @override
  String get programIdOptionalLabel => 'Program ID (optional)';

  @override
  String get errorEnterFullName => 'Enter the name';

  @override
  String get errorEnterEmailField => 'Enter the email';

  @override
  String get errorEnterPasswordField => 'Enter a password';

  @override
  String createUserSuccessMessage(String nombre) {
    return 'User \"$nombre\" created successfully';
  }

  @override
  String get errorEmailInUse => 'An account with that email already exists.';

  @override
  String get errorInvalidEmailAuth => 'The email is not valid.';

  @override
  String get errorWeakPassword => 'Password must be at least 6 characters.';

  @override
  String get errorCreateUserGeneric =>
      'An error occurred while creating the user. Please try again.';

  @override
  String aboutVersionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get aboutDescription =>
      'MyVolunteer is an app designed to support the organization of volunteers, programs, activities, and attendance for all volunteer work.';

  @override
  String get aboutDevelopedBy => 'Developed by David and Daniel';

  @override
  String errorGeneric(String code) {
    return 'Error: $code';
  }

  @override
  String get pendingFeature => 'Pending feature';
}
