import 'dart:typed_data';

import 'package:provider/provider.dart';
import 'package:proyecto/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:proyecto/services/auth_service.dart';
import 'package:proyecto/widgets/app_navigation_bar.dart';

class InfoUsuario extends StatefulWidget {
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

      setState(() {
        cargandoFoto = false;
      });
    }
  }

  Future<void> editarPerfil() async {
    final profesor = AuthService.profesor;

    if (profesor == null) return;

    Uint8List? imagenSeleccionada;
    String? tipoImagen;
    bool guardando = false;

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, actualizarDialogo) {
            return AlertDialog(
              title: const Text('Editar perfil'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 65,
                    backgroundImage: imagenSeleccionada != null
                        ? MemoryImage(imagenSeleccionada!)
                        : foto != null
                        ? MemoryImage(foto!)
                        : null,
                    child: imagenSeleccionada == null && foto == null
                        ? const Icon(Icons.person, size: 65)
                        : null,
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: guardando
                        ? null
                        : () async {
                            final picker = ImagePicker();

                            final imagen = await picker.pickImage(
                              source: ImageSource.gallery,
                              imageQuality: 85,
                            );

                            if (imagen == null) return;

                            final extension = imagen.name
                                .split('.')
                                .last
                                .toLowerCase();

                            if (extension != 'jpg' &&
                                extension != 'jpeg' &&
                                extension != 'png') {
                              ScaffoldMessenger.of(this.context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Selecciona una imagen JPG o PNG',
                                  ),
                                ),
                              );
                              return;
                            }

                            final bytes = await imagen.readAsBytes();

                            actualizarDialogo(() {
                              imagenSeleccionada = bytes;
                              tipoImagen = extension == 'png'
                                  ? 'image/png'
                                  : 'image/jpeg';
                            });
                          },
                    icon: const Icon(Icons.image),
                    label: const Text('Seleccionar fotografía'),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: guardando
                      ? null
                      : () => Navigator.pop(dialogContext),
                  child: const Text('Cancelar'),
                ),

                if (foto != null)
                  TextButton(
                    onPressed: guardando
                        ? null
                        : () async {
                            actualizarDialogo(() {
                              guardando = true;
                            });

                            try {
                              await AuthService.eliminarFoto(profesor.id);

                              if (!mounted) return;

                              setState(() {
                                foto = null;
                              });

                              Navigator.pop(dialogContext);

                              ScaffoldMessenger.of(this.context).showSnackBar(
                                const SnackBar(
                                  content: Text('Fotografía eliminada'),
                                ),
                              );
                            } catch (_) {
                              actualizarDialogo(() {
                                guardando = false;
                              });
                            }
                          },
                    child: const Text('Eliminar foto'),
                  ),

                ElevatedButton(
                  onPressed: imagenSeleccionada == null || guardando
                      ? null
                      : () async {
                          actualizarDialogo(() {
                            guardando = true;
                          });

                          try {
                            await AuthService.subirFoto(
                              profesor.id,
                              imagenSeleccionada!,
                              tipoImagen!,
                            );

                            if (!mounted) return;

                            setState(() {
                              foto = imagenSeleccionada;
                            });

                            Navigator.pop(dialogContext);

                            ScaffoldMessenger.of(this.context).showSnackBar(
                              const SnackBar(
                                content: Text('Fotografía guardada'),
                              ),
                            );
                          } catch (e) {
                            actualizarDialogo(() {
                              guardando = false;
                            });

                            ScaffoldMessenger.of(this.context).showSnackBar(
                              SnackBar(content: Text('Error al guardar: $e')),
                            );
                          }
                        },
                  child: guardando
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Guardar'),
                ),
              ],
            );
          },
        );
      },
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

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  profesor?.nombreCompleto.isNotEmpty == true
                      ? profesor!.nombreCompleto
                      : profesor?.usuario ?? 'Nombre de usuario',
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),

            const SizedBox(height: 10),

            ElevatedButton.icon(
              onPressed: editarPerfil,
              icon: const Icon(Icons.edit),
              label: const Text('Editar perfil'),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Icon(Icons.email, color: Colors.blue, size: 15),
                  const Text(
                    'Usuario: ',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      profesor?.usuario ?? '',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Icon(Icons.phone, color: Colors.blue, size: 15),
                  const Text(
                    'Telefono: ',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      profesor?.telefono ?? 'No disponible',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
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
      bottomNavigationBar: const AppNavigationBar(indiceActual: 1), // home
    );
  }
}
