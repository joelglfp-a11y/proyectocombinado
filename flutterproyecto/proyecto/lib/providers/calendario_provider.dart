import 'package:flutter/material.dart';
import 'package:proyecto/models/rango_bloqueo.dart';

class CalendarioProvider extends ChangeNotifier {
  List<RangoBloqueo> _bloqueos = [];
  bool cargando = false;
  String? error;

  List<RangoBloqueo> get bloqueos => List.unmodifiable(_bloqueos);

  bool estaBloqueado(DateTime dia) =>
      _bloqueos.any((r) => !dia.isBefore(r.inicio) && !dia.isAfter(r.fin));

  Future<void> cargarBloqueos() async {
    cargando = true;
    error = null;
    notifyListeners();
    try {
      // Aquí irá la llamada a la API. De momento, datos de prueba:
      _bloqueos = [
        RangoBloqueo(DateTime.utc(2026, 12, 24), DateTime.utc(2027, 1, 6)),
        RangoBloqueo.dia(DateTime.utc(2026, 12, 31)),
        RangoBloqueo.dia(DateTime.utc(2027, 2, 14)),
      ];
    } catch (e) {
      error = 'No se pudieron cargar los bloqueos';
    }
    cargando = false;
    notifyListeners();
  }
}
