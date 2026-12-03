import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:proyecto/services/auth_service.dart';

/// Lo que devuelve el diálogo al cerrarse con un cambio.
/// bytes == null significa que la foto se ha eliminado.
class FotoResultado {
  final Uint8List? bytes;
  const FotoResultado(this.bytes);
}

class EditarPerfilDialog extends StatefulWidget {
  final int profesorId;
  final Uint8List? fotoActual;

  const EditarPerfilDialog({
    super.key,
    required this.profesorId,
    required this.fotoActual,
  });

  @override
  State<EditarPerfilDialog> createState() => _EditarPerfilDialogState();
}

class _EditarPerfilDialogState extends State<EditarPerfilDialog> {
  Uint8List? _seleccionada;
  String? _tipo;
  bool _guardando = false;

  void _mensaje(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> _elegirImagen() async {
    final imagen = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 800,
      maxHeight: 800,
    );
    if (imagen == null) return;

    final extension = imagen.name.split('.').last.toLowerCase();
    if (extension != 'jpg' && extension != 'jpeg' && extension != 'png') {
      _mensaje('Selecciona una imagen JPG o PNG');
      return;
    }

    final bytes = await imagen.readAsBytes();
    if (!mounted) return;

    setState(() {
      _seleccionada = bytes;
      _tipo = extension == 'png' ? 'image/png' : 'image/jpeg';
    });
  }

  Future<void> _guardar() async {
    setState(() => _guardando = true);
    try {
      await AuthService.subirFoto(widget.profesorId, _seleccionada!, _tipo!);
      if (!mounted) return;
      Navigator.pop(context, FotoResultado(_seleccionada));
    } catch (e) {
      if (!mounted) return;
      setState(() => _guardando = false);
      _mensaje('Error al guardar: $e');
    }
  }

  Future<void> _eliminar() async {
    setState(() => _guardando = true);
    try {
      await AuthService.eliminarFoto(widget.profesorId);
      if (!mounted) return;
      Navigator.pop(context, const FotoResultado(null));
    } catch (e) {
      if (!mounted) return;
      setState(() => _guardando = false);
      _mensaje('Error al eliminar: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final previa = _seleccionada ?? widget.fotoActual;

    return AlertDialog(
      title: const Text('Editar perfil'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 65,
            backgroundImage: previa != null ? MemoryImage(previa) : null,
            child: previa == null ? const Icon(Icons.person, size: 65) : null,
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _guardando ? null : _elegirImagen,
            icon: const Icon(Icons.image),
            label: const Text('Seleccionar fotografía'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _guardando ? null : () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        if (widget.fotoActual != null)
          TextButton(
            onPressed: _guardando ? null : _eliminar,
            child: const Text('Eliminar foto'),
          ),
        ElevatedButton(
          onPressed: _seleccionada == null || _guardando ? null : _guardar,
          child: _guardando
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Guardar'),
        ),
      ],
    );
  }
}
