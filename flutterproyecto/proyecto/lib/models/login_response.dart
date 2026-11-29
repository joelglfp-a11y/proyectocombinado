import 'package:proyecto/models/profesor.dart';

class LoginResponse {
  final String token;
  final Profesor profesor;

  LoginResponse({required this.token, required this.profesor});

  // La API responde: { "token": "...", "profesor": { ... } }
  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
    token: json['token'] as String,
    profesor: Profesor.fromJson(json['profesor'] as Map<String, dynamic>),
  );
}
