import 'package:flutter/material.dart';
import 'package:proyecto/models/calendario.dart';
import 'package:proyecto/models/rango_bloqueo.dart';
import 'package:proyecto/services/calendario_service.dart';

class CalendarioProvider extends ChangeNotifier {
  final CalendarioService _servicio = CalendarioService();

  List<RangoBloqueo> _bloqueos = [];
  bool cargando = false;
  String? error;

  List<RangoBloqueo> get bloqueos => List.unmodifiable(_bloqueos);

  bool estaBloqueado(DateTime dia) {
    return _bloqueos.any((rango) {
      final fecha = DateTime(dia.year, dia.month, dia.day);
      final inicio = DateTime(
        rango.inicio.year,
        rango.inicio.month,
        rango.inicio.day,
      );
      final fin = DateTime(rango.fin.year, rango.fin.month, rango.fin.day);

      return !fecha.isBefore(inicio) && !fecha.isAfter(fin);
    });
  }

  Future<void> cargarBloqueos() async {
    cargando = true;
    error = null;
    notifyListeners();

    try {
      final List<Calendario> datos = await _servicio.obtenerBloqueos(
        inicio: DateTime(2025, 1, 1),
        fin: DateTime(2030, 12, 31),
      );

      _bloqueos = datos.map((bloqueo) {
        return RangoBloqueo.dia(bloqueo.fecha);
      }).toList();
    } catch (e) {
      error = 'No se pudieron cargar los bloqueos';
    }

    cargando = false;
    notifyListeners();
  }
}
