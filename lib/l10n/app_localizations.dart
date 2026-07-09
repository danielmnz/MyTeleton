import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'MyVolunteer'**
  String get appTitle;

  /// No description provided for @welcomeVolunteer.
  ///
  /// In es, this message translates to:
  /// **'Bienvenid@ voluntari@'**
  String get welcomeVolunteer;

  /// No description provided for @programs.
  ///
  /// In es, this message translates to:
  /// **'Programas'**
  String get programs;

  /// No description provided for @activities.
  ///
  /// In es, this message translates to:
  /// **'Actividades'**
  String get activities;

  /// No description provided for @settings.
  ///
  /// In es, this message translates to:
  /// **'Configuración'**
  String get settings;

  /// No description provided for @logout.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get logout;

  /// No description provided for @login.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get login;

  /// No description provided for @email.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get email;

  /// No description provided for @password.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get password;

  /// No description provided for @enter.
  ///
  /// In es, this message translates to:
  /// **'Entrar'**
  String get enter;

  /// No description provided for @loginTitle.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get loginTitle;

  /// No description provided for @emailLabel.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get passwordLabel;

  /// No description provided for @enterButton.
  ///
  /// In es, this message translates to:
  /// **'Entrar'**
  String get enterButton;

  /// No description provided for @noAccountHint.
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta? Pídele a tu jefe de gestión que la cree por ti.'**
  String get noAccountHint;

  /// No description provided for @errorEnterEmail.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu correo'**
  String get errorEnterEmail;

  /// No description provided for @errorInvalidEmail.
  ///
  /// In es, this message translates to:
  /// **'Correo no válido'**
  String get errorInvalidEmail;

  /// No description provided for @errorEnterPassword.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu contraseña'**
  String get errorEnterPassword;

  /// No description provided for @errorMinPassword.
  ///
  /// In es, this message translates to:
  /// **'Mínimo 6 caracteres'**
  String get errorMinPassword;

  /// No description provided for @errorUserNotFound.
  ///
  /// In es, this message translates to:
  /// **'No existe una cuenta con ese correo.'**
  String get errorUserNotFound;

  /// No description provided for @errorWrongPassword.
  ///
  /// In es, this message translates to:
  /// **'Correo o contraseña incorrectos.'**
  String get errorWrongPassword;

  /// No description provided for @errorUserDisabled.
  ///
  /// In es, this message translates to:
  /// **'Esta cuenta ha sido deshabilitada.'**
  String get errorUserDisabled;

  /// No description provided for @errorUnexpected.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error inesperado. Intenta de nuevo.'**
  String get errorUnexpected;

  /// No description provided for @notifications.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get notifications;

  /// No description provided for @about.
  ///
  /// In es, this message translates to:
  /// **'Acerca de'**
  String get about;

  /// No description provided for @createUser.
  ///
  /// In es, this message translates to:
  /// **'Crear usuario'**
  String get createUser;

  /// No description provided for @defaultUserName.
  ///
  /// In es, this message translates to:
  /// **'nombre_usuario'**
  String get defaultUserName;

  /// No description provided for @accountSection.
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get accountSection;

  /// No description provided for @nameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get nameLabel;

  /// No description provided for @changeNameTitle.
  ///
  /// In es, this message translates to:
  /// **'Cambiar nombre'**
  String get changeNameTitle;

  /// No description provided for @roleLabel.
  ///
  /// In es, this message translates to:
  /// **'Rol'**
  String get roleLabel;

  /// No description provided for @roleJefeGestion.
  ///
  /// In es, this message translates to:
  /// **'Jefe de gestión'**
  String get roleJefeGestion;

  /// No description provided for @roleCoordinador.
  ///
  /// In es, this message translates to:
  /// **'Coordinador'**
  String get roleCoordinador;

  /// No description provided for @roleVoluntario.
  ///
  /// In es, this message translates to:
  /// **'Voluntario'**
  String get roleVoluntario;

  /// No description provided for @preferencesSection.
  ///
  /// In es, this message translates to:
  /// **'Preferencias'**
  String get preferencesSection;

  /// No description provided for @notificationsEnabledLabel.
  ///
  /// In es, this message translates to:
  /// **'Activadas'**
  String get notificationsEnabledLabel;

  /// No description provided for @notificationsDisabledLabel.
  ///
  /// In es, this message translates to:
  /// **'Desactivadas'**
  String get notificationsDisabledLabel;

  /// No description provided for @languageLabel.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get languageLabel;

  /// No description provided for @selectLanguageTitle.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un idioma'**
  String get selectLanguageTitle;

  /// No description provided for @appSection.
  ///
  /// In es, this message translates to:
  /// **'Aplicación'**
  String get appSection;

  /// No description provided for @cancelButton.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancelButton;

  /// No description provided for @saveButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get saveButton;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmContent.
  ///
  /// In es, this message translates to:
  /// **'¿Seguro que quieres cerrar sesión?'**
  String get logoutConfirmContent;

  /// No description provided for @retryButton.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retryButton;

  /// No description provided for @errorLoadProfile.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar tu información. Intenta de nuevo.'**
  String get errorLoadProfile;

  /// No description provided for @profileNotFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontró tu perfil en la base de datos.'**
  String get profileNotFound;

  /// No description provided for @nameUpdatedMessage.
  ///
  /// In es, this message translates to:
  /// **'Nombre actualizado.'**
  String get nameUpdatedMessage;

  /// No description provided for @connectionSlowMessage.
  ///
  /// In es, this message translates to:
  /// **'La conexión está tardando más de lo normal. Verifica tu internet e intenta de nuevo.'**
  String get connectionSlowMessage;

  /// No description provided for @errorUpdateNameMessage.
  ///
  /// In es, this message translates to:
  /// **'No se pudo actualizar el nombre.'**
  String get errorUpdateNameMessage;

  /// No description provided for @newActivityButton.
  ///
  /// In es, this message translates to:
  /// **'Nueva actividad'**
  String get newActivityButton;

  /// No description provided for @noDateLabel.
  ///
  /// In es, this message translates to:
  /// **'Sin fecha'**
  String get noDateLabel;

  /// No description provided for @enrolledSuccessMessage.
  ///
  /// In es, this message translates to:
  /// **'¡Te inscribiste correctamente!'**
  String get enrolledSuccessMessage;

  /// No description provided for @enrollmentCancelledMessage.
  ///
  /// In es, this message translates to:
  /// **'Inscripción cancelada.'**
  String get enrollmentCancelledMessage;

  /// No description provided for @errorCancelEnrollment.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cancelar la inscripción.'**
  String get errorCancelEnrollment;

  /// No description provided for @deleteActivityTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar actividad'**
  String get deleteActivityTitle;

  /// No description provided for @deleteActivityContent.
  ///
  /// In es, this message translates to:
  /// **'¿Seguro que quieres eliminar \"{nombre}\"? Esta acción no se puede deshacer.'**
  String deleteActivityContent(String nombre);

  /// No description provided for @deleteButton.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get deleteButton;

  /// No description provided for @activityDeletedMessage.
  ///
  /// In es, this message translates to:
  /// **'Actividad eliminada.'**
  String get activityDeletedMessage;

  /// No description provided for @errorDeleteActivity.
  ///
  /// In es, this message translates to:
  /// **'No se pudo eliminar la actividad.'**
  String get errorDeleteActivity;

  /// No description provided for @errorOccurred.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error: {error}'**
  String errorOccurred(String error);

  /// No description provided for @noActivitiesAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay actividades disponibles por el momento.'**
  String get noActivitiesAvailable;

  /// No description provided for @slotsLabel.
  ///
  /// In es, this message translates to:
  /// **'Cupos: {current}/{max}'**
  String slotsLabel(int current, int max);

  /// No description provided for @cancelEnrollmentButton.
  ///
  /// In es, this message translates to:
  /// **'Cancelar inscripción'**
  String get cancelEnrollmentButton;

  /// No description provided for @enrollButton.
  ///
  /// In es, this message translates to:
  /// **'Inscribirme'**
  String get enrollButton;

  /// No description provided for @noSlotsButton.
  ///
  /// In es, this message translates to:
  /// **'Sin cupo'**
  String get noSlotsButton;

  /// No description provided for @activityNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la actividad'**
  String get activityNameLabel;

  /// No description provided for @descriptionLabel.
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get descriptionLabel;

  /// No description provided for @locationLabel.
  ///
  /// In es, this message translates to:
  /// **'Ubicación'**
  String get locationLabel;

  /// No description provided for @programIdLabel.
  ///
  /// In es, this message translates to:
  /// **'ID del programa'**
  String get programIdLabel;

  /// No description provided for @programIdHelper.
  ///
  /// In es, this message translates to:
  /// **'Reemplázalo por un selector cuando tengas el modelo de Programa'**
  String get programIdHelper;

  /// No description provided for @maxCapacityLabel.
  ///
  /// In es, this message translates to:
  /// **'Cupo máximo'**
  String get maxCapacityLabel;

  /// No description provided for @selectDateTimeLabel.
  ///
  /// In es, this message translates to:
  /// **'Selecciona fecha y hora'**
  String get selectDateTimeLabel;

  /// No description provided for @dateTimeSelectedLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha: {fecha}'**
  String dateTimeSelectedLabel(String fecha);

  /// No description provided for @errorSelectDate.
  ///
  /// In es, this message translates to:
  /// **'Selecciona la fecha y hora de la actividad.'**
  String get errorSelectDate;

  /// No description provided for @errorIdentifyUser.
  ///
  /// In es, this message translates to:
  /// **'No se pudo identificar al usuario actual.'**
  String get errorIdentifyUser;

  /// No description provided for @errorCreateActivity.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear la actividad. Intenta de nuevo.'**
  String get errorCreateActivity;

  /// No description provided for @errorEnterName.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un nombre'**
  String get errorEnterName;

  /// No description provided for @errorEnterProgram.
  ///
  /// In es, this message translates to:
  /// **'Ingresa el programa'**
  String get errorEnterProgram;

  /// No description provided for @errorEnterValidNumber.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un número mayor a 0'**
  String get errorEnterValidNumber;

  /// No description provided for @createActivityButton.
  ///
  /// In es, this message translates to:
  /// **'Crear actividad'**
  String get createActivityButton;

  /// No description provided for @fullNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre completo'**
  String get fullNameLabel;

  /// No description provided for @temporaryPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña temporal'**
  String get temporaryPasswordLabel;

  /// No description provided for @temporaryPasswordHelper.
  ///
  /// In es, this message translates to:
  /// **'El usuario podrá cambiarla después'**
  String get temporaryPasswordHelper;

  /// No description provided for @phoneOptionalLabel.
  ///
  /// In es, this message translates to:
  /// **'Teléfono (opcional)'**
  String get phoneOptionalLabel;

  /// No description provided for @programIdOptionalLabel.
  ///
  /// In es, this message translates to:
  /// **'ID del programa (opcional)'**
  String get programIdOptionalLabel;

  /// No description provided for @errorEnterFullName.
  ///
  /// In es, this message translates to:
  /// **'Ingresa el nombre'**
  String get errorEnterFullName;

  /// No description provided for @errorEnterEmailField.
  ///
  /// In es, this message translates to:
  /// **'Ingresa el correo'**
  String get errorEnterEmailField;

  /// No description provided for @errorEnterPasswordField.
  ///
  /// In es, this message translates to:
  /// **'Ingresa una contraseña'**
  String get errorEnterPasswordField;

  /// No description provided for @createUserSuccessMessage.
  ///
  /// In es, this message translates to:
  /// **'Usuario \"{nombre}\" creado con éxito'**
  String createUserSuccessMessage(String nombre);

  /// No description provided for @errorEmailInUse.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una cuenta con ese correo.'**
  String get errorEmailInUse;

  /// No description provided for @errorInvalidEmailAuth.
  ///
  /// In es, this message translates to:
  /// **'El correo no es válido.'**
  String get errorInvalidEmailAuth;

  /// No description provided for @errorWeakPassword.
  ///
  /// In es, this message translates to:
  /// **'La contraseña debe tener al menos 6 caracteres.'**
  String get errorWeakPassword;

  /// No description provided for @errorCreateUserGeneric.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error al crear el usuario. Intenta de nuevo.'**
  String get errorCreateUserGeneric;

  /// No description provided for @aboutVersionLabel.
  ///
  /// In es, this message translates to:
  /// **'Versión {version}'**
  String aboutVersionLabel(String version);

  /// No description provided for @aboutDescription.
  ///
  /// In es, this message translates to:
  /// **'MyVolunteer es una aplicación pensada para apoyar la organización de voluntarios, programas, actividades y asistencia para todos los voluntariados'**
  String get aboutDescription;

  /// No description provided for @aboutDevelopedBy.
  ///
  /// In es, this message translates to:
  /// **'Desarrollado por David y Daniel'**
  String get aboutDevelopedBy;

  /// No description provided for @errorGeneric.
  ///
  /// In es, this message translates to:
  /// **'Error: {code}'**
  String errorGeneric(String code);

  /// No description provided for @pendingFeature.
  ///
  /// In es, this message translates to:
  /// **'Función pendiente'**
  String get pendingFeature;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
