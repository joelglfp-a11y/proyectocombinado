# 11 Puesta en marcha
## Puesta en marcha del proyecto

# 11.1. Requisitos previos
El hardware necesario es un ordenador, donde estará alojada la base de datos y la API, y dependiendo de la aplicacion que se quiera usar, un ordenador (sirve el mismo que aloja el servidor) o un movil.

El software necesario en el ordenador de la base de datos es maven, un IDE (InteliJ por ejemplo), y XAMPP.

Versiones necesarias:

- SDK: 3.13.5

- Flutter: 3.47.7

- Dart: 3.13.5

- Maven: 3.9.11


# 11.2. Instalación
## Instalación de dependencias.
Las dependencias de maven se instalan automaticamente en el proyecto de maven desde InteliJ, en caso de no hacerse automaticamente se podrá hacer manualmente haciendo click derecho en el archivo pom.xml y seleccionar "Descargar dependencias".

## Configuración de la base de datos.
La base de datos debe crearse manualmente, una vez creada y enlazada con la aplicacion de Spring se rellenará automaticamente con las tablas y relaciones necesarias. La manera de enlazarlas es mediante el archivo "application.properties" en la carpeta del proyecto Spring.

# 11.3. Ejecución
Las aplicaciones, tanto la de escritorio como de movil bastarian con descargar su respectivo ejecutable y ejectuarlo. 


# 11.4. Despliegue
El ordenador elegido se utilizará como servidor local en la red del insituto, para que mediante las consultas, los usuarios conectados a la red del centro sean capaces de aprovechar todas las funcionalidades que se les ofrece en la aplicacion.