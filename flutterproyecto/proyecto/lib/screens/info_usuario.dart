import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:proyecto/providers/theme_provider.dart';
import 'package:proyecto/services/auth_service.dart';
import 'package:proyecto/widgets/app_navigation_bar.dart';
<<<<<<< HEAD
=======
import 'package:proyecto/widgets/dato_perfil.dart';
import 'package:proyecto/widgets/editar_perfil_usuario.dart';
>>>>>>> a2f797d60690e2375be4f2ac69c75ef00419906b

class InfoUsuario extends StatefulWidget {
  const InfoUsuario({super.key});

  @override
  State<InfoUsuario> createState() => _InfoUsuarioState();
}

class _InfoUsuarioState extends State<InfoUsuario> {
  Uint8List? foto;
  bool cargandoFoto = true;

  @override
  void initState() {
    super.initState();
    cargarFoto();
  }

  Future<void> cargarFoto() async {
    final profesor = AuthService.profesor;
    if (profesor == null) return;

    try {
      final imagen = await AuthService.obtenerFoto(profesor.id);
      if (!mounted) return;
      setState(() {
        foto = imagen;
        cargandoFoto = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => cargandoFoto = false);
    }
  }

  Future<void> editarPerfil() async {
    final profesor = AuthService.profesor;
    if (profesor == null) return;

    final resultado = await showDialog<FotoResultado>(
      context: context,
      builder: (_) =>
          EditarPerfilDialog(profesorId: profesor.id, fotoActual: foto),
    );

    if (resultado == null || !mounted) return;

    setState(() => foto = resultado.bytes);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          resultado.bytes == null
              ? 'Fotografía eliminada'
              : 'Fotografía guardada',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profesor = AuthService.profesor;

    return Scaffold(
      appBar: AppBar(title: const Text('Información del Usuario')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.all(6.5),
                child: CircleAvatar(
                  backgroundImage: foto != null
                      ? MemoryImage(foto!)
                      : const AssetImage('assets/usuario.jpg') as ImageProvider,
                  radius: 65,
                  child: cargandoFoto
                      ? const CircularProgressIndicator()
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Text(
              profesor?.nombreCompleto.isNotEmpty == true
                  ? profesor!.nombreCompleto
                  : profesor?.usuario ?? 'Nombre de usuario',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: editarPerfil,
              icon: const Icon(Icons.edit),
              label: const Text('Editar perfil'),
            ),
            const SizedBox(height: 30),
            DatoPerfil(
              icono: Icons.person,
              etiqueta: 'Usuario',
              valor: profesor?.usuario ?? '',
            ),
            DatoPerfil(
              icono: Icons.phone,
              etiqueta: 'Teléfono',
              valor: profesor?.telefono ?? 'No disponible',
            ),
            const Divider(),
            SwitchListTile(
              title: const Text('Modo oscuro'),
              secondary: const Icon(Icons.dark_mode),
              value: Theme.of(context).brightness == Brightness.dark,
              onChanged: (oscuro) {
                context.read<ThemeProvider>().setThemeMode(
                  oscuro ? ThemeMode.dark : ThemeMode.light,
                );
              },
            ),
          ],
        ),
      ),
<<<<<<< HEAD
      bottomNavigationBar: const AppNavigationBar(indiceActual: 1), // home
=======
      bottomNavigationBar: const AppNavigationBar(indiceActual: 2),
>>>>>>> a2f797d60690e2375be4f2ac69c75ef00419906b
    );
  }
}
