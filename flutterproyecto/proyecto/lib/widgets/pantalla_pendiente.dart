import 'package:flutter/material.dart';

class PantallaPendiente extends StatelessWidget {
  final String titulo;

  const PantallaPendiente({super.key, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [const SizedBox(height: 8), Text('$titulo: próximamente')],
        ),
      ),
    );
  }
}
