// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'MyVolunteer';

  @override
  String get welcomeVolunteer => 'Bienvenid@ voluntari@';

  @override
  String get programs => 'Programas';

  @override
  String get activities => 'Actividades';

  @override
  String get settings => 'Configuración';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get enter => 'Entrar';

  @override
  String get loginTitle => 'Iniciar sesión';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get enterButton => 'Entrar';

  @override
  String get noAccountHint =>
      '¿No tienes cuenta? Pídele a tu jefe de gestión que la cree por ti.';

  @override
  String get errorEnterEmail => 'Ingresa tu correo';

  @override
  String get errorInvalidEmail => 'Correo no válido';

  @override
  String get errorEnterPassword => 'Ingresa tu contraseña';

  @override
  String get errorMinPassword => 'Mínimo 6 caracteres';

  @override
  String get errorUserNotFound => 'No existe una cuenta con ese correo.';

  @override
  String get errorWrongPassword => 'Correo o contraseña incorrectos.';

  @override
  String get errorUserDisabled => 'Esta cuenta ha sido deshabilitada.';

  @override
  String get errorUnexpected =>
      'Ocurrió un error inesperado. Intenta de nuevo.';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get about => 'Acerca de';

  @override
  String get createUser => 'Crear usuario';

  @override
  String get defaultUserName => 'nombre_usuario';

  @override
  String get accountSection => 'Cuenta';

  @override
  String get nameLabel => 'Nombre';

  @override
  String get changeNameTitle => 'Cambiar nombre';

  @override
  String get roleLabel => 'Rol';

  @override
  String get roleJefeGestion => 'Jefe de gestión';

  @override
  String get roleCoordinador => 'Coordinador';

  @override
  String get roleVoluntario => 'Voluntario';

  @override
  String get preferencesSection => 'Preferencias';

  @override
  String get notificationsEnabledLabel => 'Activadas';

  @override
  String get notificationsDisabledLabel => 'Desactivadas';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get selectLanguageTitle => 'Selecciona un idioma';

  @override
  String get appSection => 'Aplicación';

  @override
  String get cancelButton => 'Cancelar';

  @override
  String get saveButton => 'Guardar';

  @override
  String get logoutConfirmTitle => 'Cerrar sesión';

  @override
  String get logoutConfirmContent => '¿Seguro que quieres cerrar sesión?';

  @override
  String get retryButton => 'Reintentar';

  @override
  String get errorLoadProfile =>
      'No se pudo cargar tu información. Intenta de nuevo.';

  @override
  String get profileNotFound => 'No se encontró tu perfil en la base de datos.';

  @override
  String get nameUpdatedMessage => 'Nombre actualizado.';

  @override
  String get connectionSlowMessage =>
      'La conexión está tardando más de lo normal. Verifica tu internet e intenta de nuevo.';

  @override
  String get errorUpdateNameMessage => 'No se pudo actualizar el nombre.';

  @override
  String get newActivityButton => 'Nueva actividad';

  @override
  String get noDateLabel => 'Sin fecha';

  @override
  String get enrolledSuccessMessage => '¡Te inscribiste correctamente!';

  @override
  String get enrollmentCancelledMessage => 'Inscripción cancelada.';

  @override
  String get errorCancelEnrollment => 'No se pudo cancelar la inscripción.';

  @override
  String get deleteActivityTitle => 'Eliminar actividad';

  @override
  String deleteActivityContent(String nombre) {
    return '¿Seguro que quieres eliminar \"$nombre\"? Esta acción no se puede deshacer.';
  }

  @override
  String get deleteButton => 'Eliminar';

  @override
  String get activityDeletedMessage => 'Actividad eliminada.';

  @override
  String get errorDeleteActivity => 'No se pudo eliminar la actividad.';

  @override
  String errorOccurred(String error) {
    return 'Ocurrió un error: $error';
  }

  @override
  String get noActivitiesAvailable =>
      'No hay actividades disponibles por el momento.';

  @override
  String slotsLabel(int current, int max) {
    return 'Cupos: $current/$max';
  }

  @override
  String get cancelEnrollmentButton => 'Cancelar inscripción';

  @override
  String get enrollButton => 'Inscribirme';

  @override
  String get noSlotsButton => 'Sin cupo';

  @override
  String get activityNameLabel => 'Nombre de la actividad';

  @override
  String get descriptionLabel => 'Descripción';

  @override
  String get locationLabel => 'Ubicación';

  @override
  String get programIdLabel => 'ID del programa';

  @override
  String get programIdHelper =>
      'Reemplázalo por un selector cuando tengas el modelo de Programa';

  @override
  String get maxCapacityLabel => 'Cupo máximo';

  @override
  String get selectDateTimeLabel => 'Selecciona fecha y hora';

  @override
  String dateTimeSelectedLabel(String fecha) {
    return 'Fecha: $fecha';
  }

  @override
  String get errorSelectDate => 'Selecciona la fecha y hora de la actividad.';

  @override
  String get errorIdentifyUser => 'No se pudo identificar al usuario actual.';

  @override
  String get errorCreateActivity =>
      'No se pudo crear la actividad. Intenta de nuevo.';

  @override
  String get errorEnterName => 'Ingresa un nombre';

  @override
  String get errorEnterProgram => 'Ingresa el programa';

  @override
  String get errorEnterValidNumber => 'Ingresa un número mayor a 0';

  @override
  String get createActivityButton => 'Crear actividad';

  @override
  String get fullNameLabel => 'Nombre completo';

  @override
  String get temporaryPasswordLabel => 'Contraseña temporal';

  @override
  String get temporaryPasswordHelper => 'El usuario podrá cambiarla después';

  @override
  String get phoneOptionalLabel => 'Teléfono (opcional)';

  @override
  String get programIdOptionalLabel => 'ID del programa (opcional)';

  @override
  String get errorEnterFullName => 'Ingresa el nombre';

  @override
  String get errorEnterEmailField => 'Ingresa el correo';

  @override
  String get errorEnterPasswordField => 'Ingresa una contraseña';

  @override
  String createUserSuccessMessage(String nombre) {
    return 'Usuario \"$nombre\" creado con éxito';
  }

  @override
  String get errorEmailInUse => 'Ya existe una cuenta con ese correo.';

  @override
  String get errorInvalidEmailAuth => 'El correo no es válido.';

  @override
  String get errorWeakPassword =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get errorCreateUserGeneric =>
      'Ocurrió un error al crear el usuario. Intenta de nuevo.';

  @override
  String aboutVersionLabel(String version) {
    return 'Versión $version';
  }

  @override
  String get aboutDescription =>
      'MyVolunteer es una aplicación pensada para apoyar la organización de voluntarios, programas, actividades y asistencia para todos los voluntariados';

  @override
  String get aboutDevelopedBy => 'Desarrollado por David y Daniel';

  @override
  String errorGeneric(String code) {
    return 'Error: $code';
  }

  @override
  String get pendingFeature => 'Función pendiente';
}
