import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:proyecto/models/rango_bloqueo.dart';

class SolicitudDiaProvider extends ChangeNotifier {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  final List<RangoBloqueo> _bloqueos = [
    RangoBloqueo(DateTime.utc(2026, 12, 24), DateTime.utc(2027, 1, 6)), // rango
    RangoBloqueo.dia(DateTime.utc(2026, 12, 31)), // día suelto
    RangoBloqueo.dia(DateTime.utc(2027, 2, 14)), // día suelto
  ];

  DateTime get focusedDay => _focusedDay;
  DateTime? get selectedDay => _selectedDay;
  List<RangoBloqueo> get bloqueos => List.unmodifiable(_bloqueos);

  bool estaBloqueado(DateTime dia) {
    return _bloqueos.any((r) => !dia.isBefore(r.inicio) && !dia.isAfter(r.fin));
  }

  void seleccionarDia(DateTime selectedDay, DateTime focusedDay) {
    _selectedDay = selectedDay;
    _focusedDay = focusedDay;
    notifyListeners();
  }
}
