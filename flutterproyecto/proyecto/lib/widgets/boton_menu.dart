import 'package:flutter/material.dart';

class BotonMenu extends StatelessWidget {
  final IconData icono;
  final String texto;
  final String ruta;

  const BotonMenu({
    super.key,
    required this.icono,
    required this.texto,
    required this.ruta,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => Navigator.pushNamed(context, ruta),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icono, size: 30),
          const SizedBox(height: 5),
          Text(texto, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
