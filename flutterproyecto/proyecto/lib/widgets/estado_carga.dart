import 'package:flutter/material.dart';

class EstadoCarga extends StatelessWidget {
  final bool cargando;
  final String? error;
  final bool vacio;
  final String mensajeVacio;
  final VoidCallback? onReintentar;
  final Widget child;

  const EstadoCarga({
    super.key,
    required this.cargando,
    required this.child,
    this.error,
    this.vacio = false,
    this.mensajeVacio = 'No hay datos',
    this.onReintentar,
  });

  @override
  Widget build(BuildContext context) {
    if (cargando) {
      return const Padding(
        padding: EdgeInsets.all(40),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (error != null) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.cloud_off, size: 48),
            const SizedBox(height: 8),
            Text(error!, textAlign: TextAlign.center),
            if (onReintentar != null)
              TextButton(
                onPressed: onReintentar,
                child: const Text('Reintentar'),
              ),
          ],
        ),
      );
    }

    if (vacio) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Center(child: Text(mensajeVacio)),
      );
    }

    return child;
  }
}
