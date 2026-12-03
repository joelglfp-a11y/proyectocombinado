# 03 Análisis de requisitos
## Análisis de requisitos del proyecto

# 3.1. Requisitos funcionales
La aplicación debe contar con dos versiones, la de escritorio y la de movil, ambas con funcionalidades distintas:
- Escritorio: Orientada a la administración, debe contener todo lo necesario para poder gestionar los datos de los dias, solicitudes, profesores y grupos.
- Movil: Orientada a los profesores, deben de poder realizar solicitudes de dias moscosos, ademas de visualizar los dias disponibles para solicitar.

Habrán dos tipos de usuarios:
- Profesores: Son el rango por defecto y se les permite realizar peticiones de dias, visualizarlos, hacer un listado de sus solicitudes y gestionar su perfil.
- Administrador: Rango superior, tienen permitido acceder a la aplicación de escritorio, en la cual podrán gestionar las peticiones, bloquear los dias, gestionar su perfil y a futuro tal vez gestionar los otros profesores.

Gestionará procesos de login, bloqueo de dias, solicitar dias, listar el historial de solicitudes y modificar perfil.

# 3.2. Requisitos no funcionales
Seguridad.
Rendimiento.
Usabilidad.
Compatibilidad.
Disponibilidad.

La API solo permite el acceso a datos mediante consultas. Para seguridad extra hemos añadido un token temporal a la hora de iniciar sesión además de cifrar las contraseñas con hash.

Todas las partes del proyecto están optimizadas hasta donde nuestro concimiento nos permite, ordenado por clases y archivos, estilos, pantallas, etc.

Ambas aplicaciones buscan ser lo más intuitivas y sencillas posibles, usando textos claros, flechas, botones y una distribución generalmente limpia.

La aplicación de escritorio será disponible con windows, mientras que la de movil es disponible con android, pero en un futuro también lo será con IOs.


# 3.3. Usuarios y roles
Habrán dos tipos de usuarios:
- Profesores: Son el rango por defecto y se les permite realizar peticiones de dias, visualizarlos, hacer un listado de sus solicitudes y gestionar su perfil. No podrán iniciar sesión en la aplicación de escritorio, solo en la de móvil.
- Administrador: Rango superior, tienen permitido acceder a la aplicación de escritorio, en la cual podrán gestionar las peticiones, bloquear los dias, gestionar su perfil y a futuro tal vez gestionar los otros profesores.

