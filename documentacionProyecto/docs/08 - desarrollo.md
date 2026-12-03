# 08 Desarrollo
## Desarrollo del proyecto

# 8.1. Preparación del entorno de desarrollo
## Instalación y configuración de las herramientas.
- API: IntelliJ IDEA, JDK 17 y Maven 3.9.11.

- Base de datos: XAMPP (MySQL).

- App de escritorio: Visual Studio 2026 con el SDK de .NET 10.

- App móvil: Flutter 3.47.7 (Dart 3.13.5), Visual Studio Code y Android Studio (con emulador).


## Configuración del proyecto.
- **API:** se configura en application.properties.
- **WPF:** la URL de la API está en Services/ApiService.c (http://localhost:8080/).
- **Flutter:** la URL está en ApiConfig.baseUrl (auth_service.dart). Hay que poner la IPv4 del PC que ejecuta la API, con móvil y PC en la misma wifi.

## Preparación de la base de datos.
Se crea en XAMPP una base de datos llamada proyectoaccesoadatos con las tablas Profesor, Calendario, GruposAlumnado, SesionHorario y Solicitudes. Después se enlaza con la API mediante spring.datasource.url, username y password. Los profesores se insertan a mano y su contraseña se guarda cifrada con BCrypt.

## Dependencias necesarias.
Maven las descarga solas desde el pom.xml. En Flutter se instalan con "flutter pub get" y en WPF no hay paquetes externos.

# 8.2. Estructura del proyecto
## Explicación de la función de los archivos principales.
- ProyectoApplication.java: arranca la API.

- SecurityConfig.java, JwtFilter.java, JwtUtil.java: seguridad y tokens.

- Controller.java: endpoints REST.

- ApiService.cs: único cliente HTTP del WPF (login, GET, POST, PUT y DELETE).

- auth_service.dart y calendario_service.dart: llamadas a la API en Flutter.

- main.dart: arranque, providers y rutas de la app móvil.


## Organización del código fuente.
- API: capas controller → service → repository → domain, más exception y security`.

- WPF: una página XAML por pantalla (Login, Inicio, Solicitud, Historial, Bloqueo, Días disponibles), estilos en Estilos.xaml, y servicio y modelos aparte.

- Flutter: separación en models, providers (estado), services (API), screens y widgets.


# 8.3. Implementación de las funcionalidades

## Login con token JWT
## Qué hace.
Valida usuario y contraseña y devuelve un token y los datos del profesor. Hay un login para profesores y otro solo para administradores (el WPF).

## Cómo se ha implementado.
La API comprueba la contraseña con BCrypt y genera un JWT firmado con caducidad. Los clientes lo envían en Authorization: Bearer. El login de admin devuelve 401 si las credenciales son incorrectas y 403 si el usuario no es administrador.

## Qué archivos intervienen.
ProfesorController, JwtUtil, JwtFilter, SecurityConfig, ApiService.cs, login_screen.dart y auth_service.dart.

## Explicación de las partes relevantes del código.
SecurityConfig deja libres solo /profesoreslogin y /profesoresloginadmin, y el resto exige token. El token móvil se guarda en flutter_secure_storage.

# Bloqueo de días (administrador)
## Qué hace.
El administrador bloquea o desbloquea días, de uno en uno o por rango, para que no se puedan solicitar.
## Cómo se ha implementado.
La pantalla WPF llama a POST /calendarios, a un endpoint de rango y a DELETE /calendarios/{fecha}. La API guarda un registro por día en la tabla Calendario.
## Qué archivos intervienen.
BloqueoPage.xaml(.cs), CalendarioController, CalendarioServiceImpl, CalendarioRepository y Calendario.java.

## Explicación de las partes relevantes del código.
addCalendarioRango recorre las fechas desde el inicio hasta el fin y crea un bloqueo por cada una.

# Consulta de días disponibles
## Qué hace.
Muestra en un calendario qué días están bloqueados y cuáles se pueden solicitar.

## Cómo se ha implementado.
Consulta GET /calendario en WPF y GET /calendariobyfechas?inicio&fin en Flutter.

## Qué archivos intervienen.
DiasDisponiblesPage.xaml(.cs), calendario_service.dart, calendario_provider.dart y solicitud_dia.dart.

## Explicación de las partes relevantes del código.
La API devuelve 400 si la fecha de inicio es posterior a la de fin.

# Perfil y foto de perfil
## Qué hace.
El profesor consulta y edita su perfil y sube, cambia o borra su foto.

## Cómo se ha implementado.
La foto se envía con PUT /profesores/{id}/foto y se guarda como binario en la tabla Profesor. GET devuelve los bytes y DELETE la elimina.

## Qué archivos intervienen.
ProfesorController, Profesor.java, info_usuario.dart, editar_perfil_usuario.dart y avatar_usuario.dart.

### Explicación de las partes relevantes del código.
La foto lleva @Lob y @JsonIgnore, así que no viaja en el JSON del profesor y solo se pide por su endpoint.

# Solicitud de día de asuntos propios
## Qué hace.
El profesor elige un día y envía la solicitud.

## Cómo se ha implementado.
Hay pantallas en ambas apps (SolicitudPage en WPF y solicitud_dia.dart en Flutter). Estado actual: en Flutter el envío aún está simulado (`DiaAsuntosPropiosProvider.enviar`), y la API no tiene todavía entidad ni endpoints de solicitudes.

## Qué archivos intervienen.
SolicitudPage.xaml(.cs), HistorialPage.xaml(.cs), dia_asuntos_propios_provider.dart y solicitud_dia.dart`.

## Explicación de las partes relevantes del código.
El provider usa ChangeNotifier y notifica a la interfaz mientras enviando es true.

# 8.4. Código fuente
## Explicación de las funciones, clases o métodos principales.
- JwtUtil.generarToken / obtenerUsuario: crea el token y lo valida (devuelve vacío si no es válido o ha caducado).

- JwtFilter: lee la cabecera Authorization y autentica la petición.

- CalendarioServiceImpl.addCalendarioRango: bloquea un rango de fechas.

- ApiService.LoginAsync / EnviarAsync: login y reintento automático con token nuevo.

- AuthService (Flutter): guarda el token, construye las cabeceras y gestiona login y foto.


## Explicación de la conexión con la base de datos.
La API usa Spring Data JPA con Hibernate y el driver MySQL Connector/J. Los datos de conexión están en application.properties y las tablas se mapean con entidades (@Entity, @Table). Las apps nunca acceden a la base de datos, solo a la API. ddl-auto=none, así que Hibernate no crea las tablas.

## Gestión de errores y excepciones, cuando proceda.
- API: excepciones propias (ProfesorNotFoundException, CalendarioNotFoundException, etc.) gestionadas con @ExceptionHandler en cada controlador. Además hay respuestas 400 (fechas incorrectas), 401 (sin token o credenciales erróneas) y 403 (no administrador).

- WPF: el enum LoginResultado (Ok, CredencialesIncorrectas, SinPermisos) y la renovación del token.

- Flutter: clase AuthException, comprobación del código HTTP y try/catch.

# 8.5. Librerías y dependencias
## Dependencias utilizadas.
- API: Spring Boot (webmvc, data-jpa, security), JJWT, MySQL Connector/J y Lombok.

- WPF: ninguna externa (solo .NET con System.Net.Http.Json).

- Flutter: http, provider, flutter_secure_storage, shared_preferences, table_calendar, lottie, image_picker, intl, cupertino_icons y flutter_native_splash.


## Versiones.
Spring Boot 4.1.2, Java 17, JJWT 0.12.6, .NET 10, Flutter 3.47.7 y Dart 3.13.5.


## Archivo de configuración de dependencias (por ejemplo, requirements.txt, package.json o equivalente).
- API: pom.xml

- WPF: ProyectoWPF.csproj

- Flutter: pubspec.yaml


# 8.6. Repositorio del proyecto
## Enlace al repositorio GitHub.
https://github.com/joelglfp-a11y/proyectocombinado

## Organización del repositorio.
Un único repositorio con cuatro carpetas: ProyectoAccesoADatos (API), ProyectoWPF (escritorio), flutterproyecto (móvil) y documentacionProyecto (MkDocs).

## Ramas utilizadas, si procede.
- main: versión estable.

- develop y DevelopFuncional: integración.

- DevelopAcessoAdatos, DevelopWPF y DevelopFlutter: una por cada parte del proyecto.

- Ramas de funcionalidad, por ejemplo encryptado-login-contraseña-profesor, foto-de-perfil-profesor, conexion-con-api, hotbar-y-otros-estetica y Screen-petición-día-asuntos-propios.

- gh-pages: documentación publicada.

## Historial de commits.
A lo largo del proyecto hemos realizado varios commits se pueden ver en https://github.com/joelglfp-a11y/proyectocombinado/commits/main