import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class AuthException implements Exception {
  final String mensaje;

  const AuthException(this.mensaje);

  @override
  String toString() => mensaje;
}

class AuthSession {
  final String accessToken;
  final String id;
  final String nombre;
  final String correo;
  final String rol;

  const AuthSession({
    required this.accessToken,
    required this.id,
    required this.nombre,
    required this.correo,
    required this.rol,
  });

  factory AuthSession.fromJson(Map<String, dynamic> json) {
    final usuario = json['user'] as Map<String, dynamic>;
    final token = json['accessToken'] as String;
    final rol = usuario['role'] as String;
    final id = usuario['id'] as String;

    if (token.isEmpty || id.isEmpty) {
      throw const FormatException('Sesion incompleta');
    }

    if (!['Estudiante', 'Tutor', 'Administrador'].contains(rol)) {
      throw const AuthException('Rol no autorizado.');
    }

    return AuthSession(
      accessToken: token,
      id: id,
      nombre: usuario['name'] as String,
      correo: usuario['email'] as String,
      rol: rol,
    );
  }
}

class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  static const String baseUrl = String.fromEnvironment(
    'AUTH_API_BASE_URL',
    defaultValue: 'http://127.0.0.1:5219',
  );

  AuthSession? _session;

  AuthSession? get session => _session;

  bool get isAuthenticated => _session != null;

  Future<AuthSession> login({
    required String correo,
    required String password,
  }) async {
    _session = null;

    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/v1/auth/login'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({'email': correo.trim(), 'contraseña': password}),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 401) {
        throw const AuthException('Correo o contraseña incorrectos.');
      }

      if (response.statusCode == 403) {
        throw const AuthException('No tienes permisos para ingresar.');
      }

      if (response.statusCode == 429) {
        throw const AuthException('Demasiados intentos. Intenta más tarde.');
      }

      if (response.statusCode != 200) {
        throw AuthException(
          'No fue posible iniciar sesión (${response.statusCode}).',
        );
      }

      final datos =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;

      final nuevaSesion = AuthSession.fromJson(datos);

      _session = nuevaSesion;

      return nuevaSesion;
    } on TimeoutException {
      throw const AuthException('El servidor tardó demasiado en responder.');
    } on http.ClientException {
      throw const AuthException(
        'No se pudo conectar con el servidor de autenticación.',
      );
    } on FormatException {
      throw const AuthException('El servidor devolvió una respuesta inválida.');
    } on TypeError {
      throw const AuthException(
        'La respuesta de autenticación está incompleta.',
      );
    }
  }

  Map<String, String> get authorizationHeaders {
    final actual = _session;

    if (actual == null) {
      throw const AuthException('No existe una sesión activa.');
    }

    return {
      'Authorization': 'Bearer ${actual.accessToken}',
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
  }

  void logout() {
    _session = null;
  }
}
