import 'dart:typed_data';

import 'package:flutter/material.dart';

class AvatarUsuario extends StatelessWidget {
  final Uint8List? foto;
  final double radio;
  final bool cargando;

  const AvatarUsuario({
    super.key,
    required this.foto,
    required this.radio,
    this.cargando = false,
  });

  static const _porDefecto = AssetImage('assets/usuario.jpg');

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'foto-perfil',
      child: SizedBox(
        width: radio * 2,
        height: radio * 2,
        child: ClipOval(
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (foto != null)
                FadeInImage(
                  placeholder: _porDefecto,
                  image: MemoryImage(foto!),
                  fit: BoxFit.cover,
                  fadeInDuration: const Duration(milliseconds: 300),
                )
              else
                Image.asset('assets/usuario.jpg', fit: BoxFit.cover),
              if (cargando) const Center(child: CircularProgressIndicator()),
            ],
          ),
        ),
      ),
    );
  }
}
