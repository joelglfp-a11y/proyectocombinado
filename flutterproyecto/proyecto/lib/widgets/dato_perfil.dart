import 'package:flutter/material.dart';

class DatoPerfil extends StatelessWidget {
  final IconData icono;
  final String etiqueta;
  final String valor;

  const DatoPerfil({
    super.key,
    required this.icono,
    required this.etiqueta,
    required this.valor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Icon(icono, color: Theme.of(context).colorScheme.primary, size: 15),
          Text(
            '$etiqueta: ',
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 5),
          Expanded(child: Text(valor, style: const TextStyle(fontSize: 18))),
        ],
      ),
    );
  }
}
