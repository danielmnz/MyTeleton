# MyVolunteer

## Sobre el proyecto

*La organización del voluntariado en tu celular*

MyVolunteer es una aplicación móvil desarrollada en Flutter, pensada para apoyar la gestión de voluntarios y actividades dentro de una organización de voluntariado.

El proyecto busca centralizar funciones que normalmente se manejan por separado, como la información del usuario, los programas disponibles, el calendario personal y la creación de usuarios según roles.

Utiliza Firebase para manejar autenticación y almacenamiento de información, permitiendo que los usuarios puedan iniciar sesión, ver su perfil, revisar actividades disponibles e inscribirse en ellas.

## Instrucciones de uso

### Instalación de la app

Para instalar la aplicación, debe dirigirse al apartado de "Releases" al costado derecho de la página, ahí encontrará el archivo "myVolunteer.apk", descargando dicho archivo desde su celular. Una vez instalado ya puede comenzar a hacer uso de la aplicación.

### Uso de la app

Al abrir la aplicación, se muestra una pantalla de carga inicial con el logo de la app. Luego, verifica si existe una sesión iniciada. 

Si el usuario no ha iniciado sesión, se muestra la pantalla de login. Para acceder, debe ingresar su correo y contraseña. Las cuentas son creadas previamente por un usuario con rol de jefe de gestión.

En caso de que no, el usuario y contraseña de testeo es:
- usuario: prueba.user@user.com
- contraseña: 111111

*Si requiere iniciar sesión como administrador (jefe de gestión), contactar a los desarrolladores*

Una vez iniciada la sesión, el usuario accede a la pantalla principal, donde puede entrar a las siguientes secciones:
- Programas
- Actividades
- Asistencia
- Calendario personal
- Perfil
- Configuración
- Acerca de

##### Login

Permite iniciar sesión mediante correo y contraseña usando Firebase Authentication.

La pantalla valida que el correo tenga un formato básico correcto y que la contraseña tenga al menos 6 caracteres. También muestra mensajes de error si los datos son incorrectos o si ocurre un problema al iniciar sesión.

##### Home

La pantalla principal muestra accesos a las secciones más importantes de la aplicación.

Desde esta pantalla se puede acceder a programas, actividades y asistencia. Además, si el usuario tiene sesión iniciada, se muestra un calendario personal con las actividades en las que está inscrito.

También cuenta con un menú lateral desde donde se puede acceder al perfil, configuración, acerca de, creación de usuarios y cierre de sesión.

##### Perfil

La pantalla de perfil muestra la información del usuario actual, como:
- Nombre
- Correo
- Rol
- Foto de perfil por defecto

El perfil obtiene la información desde el servicio de usuarios. Además, cuenta con manejo de carga, mensajes de error y opción de recargar la información.

Actualmente incluye botones preparados para cambiar foto, nombre y correo.

##### Programas

La pantalla de programas muestra una lista visual de programas disponibles dentro del voluntariado.

Cada programa muestra una imagen, nombre y descripción. Al seleccionar uno, se accede a una pantalla de detalle del programa.

##### Detalle de programa

La pantalla de detalle de programa muestra información base del programa seleccionado, como integrantes y estado.

##### Actividades

La pantalla de actividades muestra las actividades activas disponibles para los voluntarios.

Cada actividad puede mostrar:
- Nombre
- Descripción
- Fecha y hora
- Ubicación
- Cupos disponibles
- Cantidad de inscritos

Desde esta pantalla, un usuario puede inscribirse a una actividad o cancelar su inscripción.

Si el usuario tiene rol de jefe de gestión, se muestra un botón para crear una nueva actividad.

##### Crear actividad

La pantalla de creación de actividades permite registrar una nueva actividad en el sistema.

El formulario solicita:
- Nombre de la actividad
- Descripción
- Ubicación
- ID del programa
- Cupo máximo
- Fecha
- Hora

La actividad queda asociada al usuario que la creó.

##### Calendario personal

El calendario personal muestra las actividades en las que el usuario está inscrito.

Las actividades se agrupan por día y se muestran usando una vista mensual. Al seleccionar una fecha, se listan las actividades correspondientes a ese día, incluyendo hora y ubicación.

##### Crear usuario

La pantalla de crear usuario permite que un jefe de gestión registre nuevos usuarios en la aplicación.

El formulario solicita:
- Nombre completo
- Correo electrónico
- Contraseña temporal
- Teléfono
- Rol
- ID de programa, si corresponde

Los roles disponibles son:
- Jefe de gestión
- Coordinador
- Voluntario

##### Asistencia

La pantalla de asistencia existe como sección base dentro de la aplicación.

##### Configuración

La pantalla de configuración permite modificar datos y preferencias de forma temporal.

Incluye opciones como:
- Cambiar nombre
- Cambiar correo
- Cambiar rol
- Activar o desactivar notificaciones
- Activar o desactivar modo oscuro
- Cerrar sesión

Algunas funciones aún están preparadas como base visual y pueden conectarse más adelante con persistencia local o Firebase.

##### Acerca de

La pantalla Acerca de muestra información general del proyecto:
- Nombre de la aplicación
- Versión
- Descripción
- Créditos de desarrollo

## ¿Por qué es necesaria?

- Permite centralizar información del voluntariado en una sola aplicación.
- Facilita la organización de actividades y programas.
- Ayuda a que los voluntarios puedan revisar e inscribirse en actividades.
- Entrega un calendario personal con las actividades inscritas.
- Reduce la dependencia de mensajes, planillas o registros separados.

## Características propias del móvil

- Inicio de sesión mediante Firebase Authentication.
- Conexión a internet para cargar datos desde Firebase.
- Detección de conectividad mediante un banner de aviso.
- Visualización de calendario mensual.
- Navegación entre pantallas mediante tarjetas y menú lateral.
- Interfaz adaptable al tema visual de la aplicación.
- Posibilidad futura de usar cámara o galería para foto de perfil.
- Posibilidad futura de notificaciones para recordar actividades.

## Requerimientos

### Historias de usuario

- "Como voluntario, quiero ver las actividades disponibles para poder inscribirme en ellas".
- "Como usuario, quiero ver un calendario con mis actividades inscritas para organizar mejor mi tiempo".
- "Como jefe de gestión, quiero crear usuarios para administrar el acceso a la aplicación".
- "Como jefe de gestión, quiero crear actividades para que los voluntarios puedan inscribirse".

## Investigación

### Diferencias con MyVolunteer

Existen aplicaciones como Google Calendar, Trello o distintas herramientas de organización de equipos que permiten gestionar eventos, tareas y usuarios. Sin embargo, estas herramientas suelen ser generales y no están pensadas directamente para el contexto de voluntariados.

MyVolunteer se diferencia porque está enfocada en la gestión de voluntarios, programas, actividades e inscripciones dentro de una organización social.

La aplicación no solo busca mostrar eventos, sino también manejar usuarios con roles, permitir inscripciones a actividades y entregar un calendario personal para cada voluntario.

## Tecnología usada

### Flutter

Flutter fue utilizado como framework principal para desarrollar la aplicación móvil.

### Firebase

Firebase se utiliza para manejar autenticación y almacenamiento de datos.

Servicios utilizados:
- Firebase Core
- Firebase Authentication
- Cloud Firestore

### Paquetes utilizados

- firebase_core
- firebase_auth
- cloud_firestore
- table_calendar
- connectivity_plus
- intl
- image_picker

## Diagrama de flujo

```mermaid
flowchart TB

    A["Abrir aplicación"] --> B["Splash Screen"]
    B --> C["AuthGate"]

    C -->|Sin sesión| D["Login"]
    C -->|Con sesión iniciada| E["Home"]

    D -->|Correo y contraseña| F["Firebase Authentication"]
    F -->|Login correcto| E

    E --> G["Programas"]
    E --> H["Actividades"]
    E --> I["Asistencia"]
    E --> J["Calendario personal"]
    E --> K["Menú lateral"]

    K --> L["Perfil"]
    K --> M["Configuración"]
    K --> N["Acerca de"]
    K --> O["Cerrar sesión"]

    K -->|Solo jefe de gestión| P["Crear usuario"]

    H --> Q["Ver actividades activas"]
    Q --> R["Inscribirse a actividad"]
    Q --> S["Cancelar inscripción"]

    H -->|Solo jefe de gestión| T["Crear actividad"]

    J --> U["Ver actividades inscritas por fecha"]

    L --> V["Ver nombre, correo y rol"]

    Q --> W["Cloud Firestore"]
    R --> W
    S --> W
    T --> W
    P --> W
    V --> W
    U --> W
```