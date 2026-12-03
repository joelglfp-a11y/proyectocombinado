import 'package:flutter/material.dart';

<<<<<<< HEAD
=======
class _Destino {
  final String ruta;
  final IconData icono;
  final IconData iconoActivo;
  final String etiqueta;

  const _Destino(this.ruta, this.icono, this.iconoActivo, this.etiqueta);
}

>>>>>>> a2f797d60690e2375be4f2ac69c75ef00419906b
class AppNavigationBar extends StatelessWidget {
  final int indiceActual;

  const AppNavigationBar({super.key, required this.indiceActual});

<<<<<<< HEAD
  // Nombres de ruta, en el mismo orden que los destinos.
  // Cámbialos por los que tengas en routes.dart
  static const List<String> _rutas = ['home', 'solicitud_dia', 'info_usuario'];
=======
  // Un botón de la barra = una línea de esta lista.
  // El orden de la lista es el número (índice) de cada botón.
  static const List<_Destino> _destinos = [
    _Destino(
      'users',
      Icons.calendar_month_outlined,
      Icons.calendar_month,
      'Usuarios',
    ),
    _Destino(
      'solicitudDia',
      Icons.add_circle_outline,
      Icons.add_circle,
      'Solicitar',
    ),
    _Destino('infoUsuario', Icons.person_outline, Icons.person, 'Perfil'),
  ];
>>>>>>> a2f797d60690e2375be4f2ac69c75ef00419906b

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: indiceActual,
      onDestinationSelected: (i) {
<<<<<<< HEAD
        if (i == indiceActual) return; // ya estás en esa pantalla
        Navigator.pushReplacementNamed(context, _rutas[i]);
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Inicio',
        ),
        NavigationDestination(
          icon: Icon(Icons.add_circle_outline),
          selectedIcon: Icon(Icons.add_circle),
          label: 'Solicitar',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Perfil',
        ),
      ],
=======
        if (i == indiceActual) return;
        Navigator.pushReplacementNamed(context, _destinos[i].ruta);
      },
      destinations: _destinos
          .map(
            (d) => NavigationDestination(
              icon: Icon(d.icono),
              selectedIcon: Icon(d.iconoActivo),
              label: d.etiqueta,
            ),
          )
          .toList(),
>>>>>>> a2f797d60690e2375be4f2ac69c75ef00419906b
    );
  }
}
