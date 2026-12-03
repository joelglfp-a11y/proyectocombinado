import 'package:flutter/material.dart';

class AppNavigationBar extends StatelessWidget {
  final int indiceActual;

  const AppNavigationBar({super.key, required this.indiceActual});

  // Nombres de ruta, en el mismo orden que los destinos.
  // Cámbialos por los que tengas en routes.dart
  static const List<String> _rutas = ['home', 'solicitud_dia', 'info_usuario'];

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: indiceActual,
      onDestinationSelected: (i) {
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
    );
  }
}
