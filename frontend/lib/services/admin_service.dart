import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'auth_service.dart';

class AdminException implements Exception {
  final String mensaje;

  const AdminException(this.mensaje);

  @override
  String toString() => mensaje;
}

class AdminService {
  final AuthService _auth = AuthService.instance;

  static const String baseUrl = AuthService.baseUrl;

  Future<List<Map<String, String>>> obtenerUsuarios() async {
    final sesion = _auth.session;

    if (sesion == null) {
      throw const AdminException('Debes iniciar sesión.');
    }

    if (sesion.rol != 'Administrador') {
      throw const AdminException('No tienes permisos de administrador.');
    }

    try {
      final respuesta = await http
          .get(
            Uri.parse('$baseUrl/v1/users'),
            headers: _auth.authorizationHeaders,
          )
          .timeout(const Duration(seconds: 20));

      if (respuesta.statusCode == 401) {
        _auth.logout();

        throw const AdminException(
          'Tu sesión ha expirado. Inicia sesión nuevamente.',
        );
      }

      if (respuesta.statusCode == 403) {
        throw const AdminException(
          'No tienes permisos para consultar usuarios.',
        );
      }

      if (respuesta.statusCode != 200) {
        throw AdminException(
          'Error al consultar usuarios: ${respuesta.statusCode}',
        );
      }

      final datos =
          jsonDecode(utf8.decode(respuesta.bodyBytes)) as Map<String, dynamic>;

      final usuarios = datos['usuarios'] as List<dynamic>;

      return usuarios.map<Map<String, String>>((elemento) {
        final usuario = elemento as Map<String, dynamic>;

        return {
          'id': usuario['id'] as String,
          'nombre': usuario['name'] as String,
          'correo': usuario['email'] as String,
          'rol': usuario['role'] as String,
          'estado': usuario['bloqueado'] == true ? 'Bloqueado' : 'Sin bloqueo',
        };
      }).toList();
    } on TimeoutException {
      throw const AdminException('La API tardó demasiado en responder.');
    } on http.ClientException {
      throw const AdminException('No se pudo conectar con la API.');
    } on FormatException {
      throw const AdminException('La respuesta de la API no es válida.');
    } on TypeError {
      throw const AdminException(
        'Los datos recibidos no tienen el formato esperado.',
      );
    }
  }
}
