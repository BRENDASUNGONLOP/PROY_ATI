import '../services/auth_service.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/ati_header.dart';

class AdminRolesScreen extends StatelessWidget {
  const AdminRolesScreen({super.key});

  static const Color verde = Color(0xFF245C43);
  static const Color titulo = Color(0xFF004D38);
  static const Color fondo = Color(0xFFF8FAF9);
  static const Color borde = Color(0xFFDFE8E3);
  static const Color texto = Color(0xFF233D34);
  static const Color secundario = Color(0xFF61756D);

  void _editarRol(BuildContext context, String rol) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Permisos de $rol'),
        content: Text(
          rol == 'Profesor'
              ? 'Este rol pertenece al prototipo y aun no esta disponible en la API.'
              : 'La configuracion de permisos se conectara con la API de administracion.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  Widget _tarjetaRol(BuildContext context, String nombre, String descripcion) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 120),
      padding: const EdgeInsets.symmetric(horizontal: 27, vertical: 23),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borde),
        borderRadius: BorderRadius.circular(10),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final informacion = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                nombre,
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: texto,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                descripcion,
                style: GoogleFonts.inter(fontSize: 16, color: secundario),
              ),
            ],
          );

          final boton = OutlinedButton(
            onPressed: () => _editarRol(context, nombre),
            style: OutlinedButton.styleFrom(
              foregroundColor: titulo,
              minimumSize: const Size(180, 48),
              side: const BorderSide(color: Color(0xFFB7CFC2)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Editar permisos',
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          );

          if (constraints.maxWidth < 540) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [informacion, const SizedBox(height: 20), boton],
            );
          }

          return Row(
            children: [
              Expanded(child: informacion),
              const SizedBox(width: 24),
              boton,
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      body: Column(
        children: [
          AtiHeader(
            onLogout: () {
              AuthService.instance.logout();
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1096),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Roles y permisos',
                        style: GoogleFonts.inter(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: titulo,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Configura los roles y sus permisos.',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: secundario,
                        ),
                      ),
                      const SizedBox(height: 36),

                      _tarjetaRol(
                        context,
                        'Estudiante',
                        'Acceso a consultas y seguimiento.',
                      ),
                      const SizedBox(height: 20),

                      _tarjetaRol(
                        context,
                        'Tutor',
                        'Atención y gestión de solicitudes.',
                      ),
                      const SizedBox(height: 20),

                      _tarjetaRol(
                        context,
                        'Profesor',
                        'Acceso a su información académica.',
                      ),
                      const SizedBox(height: 20),

                      _tarjetaRol(
                        context,
                        'Administrador',
                        'Acceso total al sistema.',
                      ),
                      const SizedBox(height: 32),

                      ElevatedButton(
                        onPressed: () {
                          Navigator.maybePop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: verde,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(180, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          'Volver al inicio',
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
