import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../screens/login_screen.dart';

class RouteGuard extends StatelessWidget {
  final String requiredRole;
  final WidgetBuilder builder;

  const RouteGuard({
    super.key,
    required this.requiredRole,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    final auth = AuthService.instance;
    final session = auth.session;

    if (session == null) {
      return const LoginScreen();
    }

    if (session.rol != requiredRole) {
      return Scaffold(
        backgroundColor: const Color(0xFFF0F5F0),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.lock_outline,
                size: 80,
                color: Color(0xFF800020),
              ),
              const SizedBox(height: 20),
              const Text(
                'Acceso denegado',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text('Tu cuenta no tiene permisos para esta pantalla.'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  final rutas = {
                    'Estudiante': '/student-dashboard',
                    'Tutor': '/tutor-dashboard',
                    'Administrador': '/admin-dashboard',
                  };

                  final destino = rutas[session.rol];

                  if (destino == null) {
                    auth.logout();
                  }

                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    destino ?? '/login',
                    (route) => false,
                  );
                },
                child: const Text('Regresar a mi panel'),
              ),
            ],
          ),
        ),
      );
    }

    return builder(context);
  }
}
