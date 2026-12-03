import 'dart:convert';

import 'package:proyecto/models/calendario.dart';
import 'package:proyecto/services/auth_service.dart';

class CalendarioService {
  Future<List<Calendario>> obtenerBloqueos({
    required DateTime inicio,
    required DateTime fin,
  }) async {
    String formatoFecha(DateTime fecha) {
      return '${fecha.year.toString().padLeft(4, '0')}-'
          '${fecha.month.toString().padLeft(2, '0')}-'
          '${fecha.day.toString().padLeft(2, '0')}';
    }

    final response = await AuthService.get(
      '/calendariobyfechas'
      '?inicio=${formatoFecha(inicio)}'
      '&fin=${formatoFecha(fin)}',
    );

    if (response.statusCode != 200) {
      throw Exception('Error al cargar los bloqueos (${response.statusCode})');
    }

    final List<dynamic> datos = jsonDecode(utf8.decode(response.bodyBytes));

    return datos.map((dato) {
      return Calendario.fromJson(dato as Map<String, dynamic>);
    }).toList();
  }
}
