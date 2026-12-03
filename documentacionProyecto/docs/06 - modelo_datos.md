# 06 Modelo de datos
## Modelo de datos del proyecto


# 6.1. Diseño de la base de datos
La base de datos la hemos realizado mediante XAMPP en el lenguaje SQL, hemos usado el diseño que mas coherente considerabamos, consta de las siguientes tablas:

- Profesor: Los profesores y administradores registrados, les da acceso a la aplicación movil si son usuarios basicos, si son administradores les da acceso a la aplicación de escritorio también.

- Calendario: Se encarga de bloquear los dias para que no puedan ser solicitados.

- GruposAlumnado: Registra los grupos de alumnos.

- SesionHorario: Registra las horas, grupos y profesores de una sesion especifica.

- Solicitudes: Registra las solicitudes realizadas por los profesores.


# 6.2. Diagrama entidad-relación
Las entidades usadas en la base de datos son:

- Profesor: Es la tabla que gestiona todos los datos personales del profesor, sus atributos son id_profesor, nombre, apellidos, usuario, contraseña, dni, cp, localidad, telefono, direccion, cuerpo, especialidad, departamento, administrador, foto_perfil, fotoContentType.

- Calendario: Es la tabla que gestiona los datos sobre los dias bloqueados, sus atributos son id_calendario, fecha, motivo.

- GruposAlumnado: Es la tabla que gestiona los datos sobre los grupos de estudiantes, sus atributos son id_gruposAlumnado, id_profesor.

- SesionHorario: Es la tabla que gestiona los datos sobre las sesiones de clase, sus atributos son id_sesionHorario, id_grupo, id_profesor, hora_inicio, hora_fin, dia_semana.

- Solicitudes: Es la tabla que gestiona los datos sobre las solicitudes de dias, sus atributos son los siguientes id_solicitud, fecha, estado, tipo.


# 6.3. Relaciones y funcionamiento
Los datos se consultan mediante llamadas a la API respectivas para cada tabla.

Las relaciones en la base de datos son las siguientes

profesor 1:N solicitudes

profesor 1:N sesionHorario

gruposAlumnado 1:N sesionHorario
