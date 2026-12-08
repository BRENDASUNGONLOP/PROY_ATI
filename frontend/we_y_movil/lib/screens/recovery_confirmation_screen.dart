import 'package:flutter/material.dart';
import '../widgets/left_branding_panel.dart';

class RecoveryConfirmationScreen extends StatelessWidget {
  const RecoveryConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1050, maxHeight: 680),
          margin: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              // Panel Izquierdo reutilizado
              const Expanded(
                flex: 11,
                child: LeftBrandingPanel(
                  badgeText: 'ESPACIO PARA ESTUDIANTES',
                ),
              ),

              // Panel Derecho (Confirmación)
              Expanded(
                flex: 10,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Portal de alumnos',
                        style: TextStyle(
                          color: Color(0xFF265C42),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Ícono de sobre (correo)
                            const Icon(
                              Icons.drafts_outlined,
                              size: 42,
                              color: Color(0xFF265C42),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Revisa tu correo',
                              style: TextStyle(
                                color: Color(0xFF1E4D36),
                                fontWeight: FontWeight.bold,
                                fontSize: 28,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Si la dirección ingresada corresponde a una cuenta, recibirás\ninstrucciones para recuperar tu contraseña.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 13.5,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 28),

                            // Caja gris claro de aviso demostrativo
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE2EBE7),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'Esta es una confirmación demostrativa del prototipo. No se ha enviado ningún correo.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF1E293B),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Botón Volver al inicio de sesión
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton(
                                onPressed: () {
                                  // Regresa directo hasta el Login limpiando el historial
                                  Navigator.pushNamedAndRemoveUntil(
                                    context,
                                    '/login',
                                    (route) => false,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF265C42),
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text(
                                  'Volver al inicio de sesión',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}