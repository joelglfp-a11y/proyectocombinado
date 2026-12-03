# 10 Seguridad
## Seguridad del proyecto

# Sistema de autenticación.
Hemos usado un token temporal que permite controlar y gestionar el acceso de los usuarios a la aplicación. Con el token se le permite al usuario acceder a todas las funcionalidades que le permita su rol.

# Gestión de usuarios y contraseñas.
De momento no hay una manera implementada de crear los usuarios en ninguna de las dos aplicaciones, pero a futuro está pensada para ser añadida en la aplicacion de escritorio, para que sean los administradores los que gestionen los usuarios.
Los usuarios y contraseñas se añaden manualmente en la base de datos, una vez introducidas se encriptan mediante un hash.

# Control de permisos.
A los datos vulnerables solo pueden acceder o los administradores o los usuarios (exclusivamente sus propios datos). Nunca se podrá ver la contraseña, ya que está encriptada. Los usuarios basicos no tienen permiso a editar nada de la API, más allá de algunos parametros de su propio usuario.

# Protección frente a accesos no autorizados.
Si un usuario basico trata de iniciar sesion en la aplicacion de escritorio no le será posible, ya que cuenta con un login especifico que valida si tiene permisos de administrador, por ende, no será posible.

# Protección de información sensible.
La información sensible, está protegida dentro de la base de datos local. La contraseña, además, está cifrada mediante hash. Si en algun futuro consideramos que otros parametros deben ser cifrados asi serán.

# Copias de seguridad.
Se realizan manualmente desde el ordenador donde esté alojada la base de datos. A futuro podriamos añadir una funcion para realizar copias de seguridad de manera sencilla.

# Cumplimiento de la normativa de protección de datos aplicable (RGPD y LOPDGDD, cuando corresponda).
Sí se cumplen las normativas de proteccion de datos (menos por pedir los datos estrictamente necesarios, pero se podrá solucionar a futuro). La aplicacion cuenta con seguridad, confidencialidad (solo los propios usuarios o administradores pueden acceder a ellos) y se usarán unicamente con los fines establecidos por el proyecto.
