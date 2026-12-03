import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:proyecto/models/login_response.dart';
import 'package:proyecto/models/profesor.dart';

class ApiConfig {
  // IP del PC donde corre Spring Boot (en Windows: cmd -> ipconfig -> IPv4).
  // El móvil y el PC tienen que estar en la misma wifi.
  // Emulador Android: 'http://10.0.2.2:8080'
  // App de Windows:   'http://localhost:8080'
  //static const String baseUrl = 'http://10.0.2.2:8080';
  //emulado movil cable http://ipv4:8080
  static const String baseUrl = 'http://192.168.1.144:8080';
}

class AuthException implements Exception {
  final String mensaje;
  AuthException(this.mensaje);

  @override
  String toString() => mensaje;
}

class AuthService {
  static const _storage = FlutterSecureStorage();
  static const _kToken = 'token';
  static const _kProfesor = 'profesor';

  static String? _token;
  static Profesor? _profesor;

  static String? get token => _token;
  static Profesor? get profesor => _profesor;

  /// Foto del profesor logueado. Las pantallas escuchan este valor
  /// y se redibujan solas cuando cambia.
  static final ValueNotifier<Uint8List?> fotoPerfil = ValueNotifier(null);

  /// Pide la foto al servidor y la deja en fotoPerfil.
  static Future<void> cargarFotoPerfil() async {
    final p = _profesor;
    if (p == null) return;
    try {
      fotoPerfil.value = await obtenerFoto(p.id);
    } catch (_) {
      // Si falla, se queda la imagen por defecto.
    }
  }

  /// Cabeceras para las peticiones que necesitan estar logueado.
  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    if (_token != null) 'Authorization': 'Bearer $_token',
  };

  /// POST /profesoreslogin -> { "token": "...", "profesor": {...} }
  static Future<LoginResponse> login(String usuario, String contrasenya) async {
    try {
      final res = await http
          .post(
            Uri.parse('${ApiConfig.baseUrl}/profesoreslogin'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'usuario': usuario, 'contrasenya': contrasenya}),
          )
          .timeout(const Duration(seconds: 10));

      if (res.statusCode == 200) {
        final data = LoginResponse.fromJson(
          jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>,
        );
        _token = data.token;
        _profesor = data.profesor;
        await _guardarSesion(data);
        return data;
      }
      if (res.statusCode == 401) {
        throw AuthException('Usuario o contraseña incorrectos');
      }
      throw AuthException('Error del servidor (${res.statusCode})');
    } on TimeoutException {
      throw AuthException('El servidor no responde');
    } on SocketException {
      throw AuthException('No se pudo conectar con el servidor');
    } on http.ClientException {
      throw AuthException('No se pudo conectar con el servidor');
    }
  }

  /// GET autenticado. Si el token ha caducado (401) borra la sesión.
  static Future<http.Response> get(String path) async {
    final res = await http
        .get(Uri.parse('${ApiConfig.baseUrl}$path'), headers: headers)
        .timeout(const Duration(seconds: 10));
    if (res.statusCode == 401) {
      await cerrarSesion();
      throw AuthException('La sesión ha caducado, vuelve a iniciar sesión');
    }
    return res;
  }

  /// Carga el token guardado. Devuelve true si existe y no ha caducado.
  static Future<bool> cargarSesion() async {
    try {
      final t = await _storage.read(key: _kToken);
      if (t == null || _caducado(t)) {
        await cerrarSesion();
        return false;
      }
      _token = t;
      final p = await _storage.read(key: _kProfesor);
      if (p != null) {
        _profesor = Profesor.fromJson(jsonDecode(p) as Map<String, dynamic>);
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<void> cerrarSesion() async {
    _token = null;
    _profesor = null;
    fotoPerfil.value = null;
    try {
      await _storage.delete(key: _kToken);
      await _storage.delete(key: _kProfesor);
    } catch (_) {}
  }

  static Future<void> _guardarSesion(LoginResponse data) async {
    try {
      await _storage.write(key: _kToken, value: data.token);
      await _storage.write(
        key: _kProfesor,
        value: jsonEncode(data.profesor.toJson()),
      );
    } catch (_) {
      // Si no se puede guardar, la sesión sigue funcionando en memoria.
    }
  }

  // El token es un JWT: cabecera.payload.firma. El payload (base64url)
  // lleva "exp" en segundos; el servidor lo pone a 100 minutos.
  static bool _caducado(String token) {
    try {
      final partes = token.split('.');
      if (partes.length != 3) return true;
      final payload = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(partes[1]))),
      ) as Map<String, dynamic>;
      final exp = payload['exp'];
      if (exp is! num) return true;
      final caduca = DateTime.fromMillisecondsSinceEpoch(exp.toInt() * 1000);
      // 30 s de margen por si el reloj del móvil va algo adelantado
      return DateTime.now().add(const Duration(seconds: 30)).isAfter(caduca);
    } catch (_) {
      return true;
    }
  }

  static Future<void> subirFoto(int id, Uint8List imagen, String tipo) async {
    try {
      final res = await http
          .put(
            Uri.parse('${ApiConfig.baseUrl}/profesores/$id/foto'),
            headers: headers,
            body: jsonEncode({'imagen': base64Encode(imagen), 'tipo': tipo}),
          )
          .timeout(const Duration(seconds: 15));

      if (res.statusCode == 401) {
        throw AuthException('Spring Boot ha rechazado el token JWT');
      }

      if (res.statusCode == 400) {
        String motivo = 'Imagen no válida';
        try {
          final data = jsonDecode(res.body) as Map<String, dynamic>;
          motivo = data['error']?.toString() ?? motivo;
        } catch (_) {}
        throw AuthException(motivo);
      }

      if (res.statusCode == 404) {
        throw AuthException('El profesor no existe');
      }

      if (res.statusCode != 200) {
        throw AuthException(
          'Error al guardar la fotografía (${res.statusCode})',
        );
      }
    } on TimeoutException {
      throw AuthException('El servidor no responde');
    } on SocketException {
      throw AuthException('No se pudo conectar con el servidor');
    } on http.ClientException {
      throw AuthException('No se pudo conectar con el servidor');
    }
  }

  static Future<Uint8List?> obtenerFoto(int id) async {
    try {
      final res = await http
          .get(
            Uri.parse('${ApiConfig.baseUrl}/profesores/$id/foto'),
            headers: headers,
          )
          .timeout(const Duration(seconds: 15));

      if (res.statusCode == 404) {
        return null;
      }

      if (res.statusCode == 401) {
        await cerrarSesion();
        throw AuthException('La sesión ha caducado');
      }

      if (res.statusCode == 200) {
        return res.bodyBytes;
      }

      throw AuthException('Error al cargar la fotografía (${res.statusCode})');
    } on TimeoutException {
      throw AuthException('El servidor no responde');
    } on SocketException {
      throw AuthException('No se pudo conectar con el servidor');
    } on http.ClientException {
      throw AuthException('No se pudo conectar con el servidor');
    }
  }

  static Future<void> eliminarFoto(int id) async {
    final res = await http
        .delete(
          Uri.parse('${ApiConfig.baseUrl}/profesores/$id/foto'),
          headers: headers,
        )
        .timeout(const Duration(seconds: 15));

    if (res.statusCode == 401) {
      await cerrarSesion();
      throw AuthException('La sesión ha caducado');
    }

    if (res.statusCode != 200) {
      throw AuthException('Error al eliminar la fotografía');
    }
  }
}
