import 'package:flutter/material.dart';

class _Destino {
  final String ruta;
  final IconData icono;
  final IconData iconoActivo;
  final String etiqueta;

  const _Destino(this.ruta, this.icono, this.iconoActivo, this.etiqueta);
}

class AppNavigationBar extends StatelessWidget {
  final int indiceActual;

  const AppNavigationBar({super.key, required this.indiceActual});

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

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: indiceActual,
      onDestinationSelected: (i) {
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
    );
  }
}
