# 07 Arquitectura
## Arquitectura del proyecto

# 7.1. Arquitectura de la aplicación
## Tipo de arquitectura utilizada.
Arquitectura cliente-servidor con una API REST en una red local.

## Componentes principales.
- API (Spring): Controladores, servicios, repositorios y entidades.

- Base de datos (MySQL): tablas, relaciones; solo accesibles a través de la API.

- Aplicacion de escritorio (WPF, C#): paginas, ventanas y llamadas a la API.

- Aplicacion movil (Flutter): screens, widgets, providers, services y models.

## Comunicación entre componentes.
Los usuarios se comunican con la API por HTTP enviando y recibiendo JSON que son utilizados para montar los datos en las aplicaciones.


# 7.2. Lenguajes de programación
## Lenguajes utilizados.
Java 17, C#, Dart, XAML y SQL.

## Función de cada uno.
- Java: API REST

- C# y XAML: Aplicación escritorio

- Dart: Aplicación móvil

- SQL: Base de datos


# 7.3. Herramientas de desarrollo
## IDE o editor.
- InteliJ: API

- Visual Studio 2026: Aplicación de escritorio

- Visual Studio Code + Android Studio: Aplicación de movil


## Herramientas de diseño.
- Draw.io: Diseño de base de datos

- Figma: Pantallas movil

- Hoja y papel: Pantallas escritorio


# 7.4. Justificación tecnológica
El motivo por el que hemos elegido estas tecnologias es porque son las que nos han enseñado en clase y nos resulta mas comodo trabajar con herramientas y tecnologias en las que ya tenemos una base.