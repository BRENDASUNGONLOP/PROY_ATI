import '../services/auth_service.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/ati_header.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  static const verde = Color(0xFF245C43);
  static const fondo = Color(0xFFFAFCFB);
  static const titulo = Color(0xFF0B5140);
  static const texto = Color(0xFF203D35);
  static const secundario = Color(0xFF5E706A);
  static const borde = Color(0xFFE5ECE8);

  void _pendiente(BuildContext context, String modulo) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$modulo: módulo en desarrollo.')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      body: SafeArea(
        child: Column(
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 42,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1108),
                    child: SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Panel de administración',
                            style: GoogleFonts.inter(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: titulo,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Gestiona y supervisa el funcionamiento general de ATI.',
                            style: GoogleFonts.inter(
                              fontSize: 17,
                              color: secundario,
                            ),
                          ),
                          const SizedBox(height: 36),

                          // Módulos administrativos.
                          Wrap(
                            spacing: 20,
                            runSpacing: 20,
                            children: [
                              _modulo(
                                nombre: 'Usuarios',
                                descripcion: 'Gestiona cuentas de estudiantes, tutores y administradores.',
                                icono: 'admin_users.svg',
                                fondoIcono: const Color(0xFFE8F5EE),
                                boton: 'Administrar',
                                onPressed: () {
                                  Navigator.pushNamed(context, '/admin-users');
                                },
                              ),
                              _modulo(
                                nombre: 'Roles y permisos',
                                descripcion: 'Configura roles y permisos de acceso en la plataforma.',
                                icono: 'admin_roles.svg',
                                fondoIcono: const Color(0xFFFFF5E5),
                                boton: 'Configurar',
                                onPressed: () {
                                  Navigator.pushNamed(context, '/admin-roles');
                                },
                              ),
                              _modulo(
                                nombre: 'Configuración',
                                descripcion: 'Ajusta los parámetros generales del sistema y la plataforma.',
                                icono: 'admin_settings.svg',
                                fondoIcono: const Color(0xFFEEF4FD),
                                boton: 'Configurar',
                                onPressed: () {
                                  Navigator.pushNamed(
                                    context,
                                    '/admin-settings',
                                  );
                                },
                              ),
                            ],
                          ),

                          const SizedBox(height: 46),

                          Text(
                            'Actividad del sistema',
                            style: GoogleFonts.inter(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                              color: texto,
                            ),
                          ),
                          const SizedBox(height: 19),

                          // Indicadores del prototipo.
                          Wrap(
                            spacing: 20,
                            runSpacing: 20,
                            children: [
                              _metrica(
                                nombre: 'Usuarios activos hoy',
                                valor: '128',
                                icono: 'admin_active.svg',
                              ),
                              _metrica(
                                nombre: 'Solicitudes atendidas hoy',
                                valor: '18',
                                icono: 'admin_check.svg',
                              ),
                              _metrica(
                                nombre: 'Accesos al sistema hoy',
                                valor: '356',
                                icono: 'admin_shield.svg',
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          Text(
                            'Indicadores de demostración. Pendientes de conexión con la API.',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: secundario,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _modulo({
    required String nombre,
    required String descripcion,
    required String icono,
    required Color fondoIcono,
    required String boton,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 262,
      height: 374,
      padding: const EdgeInsets.fromLTRB(23, 31, 23, 28),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borde),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: fondoIcono,
              shape: BoxShape.circle,
            ),
            child: Center(child: SvgPicture.asset('assets/icons/$icono')),
          ),
          const SizedBox(height: 28),
          Text(
            nombre,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: texto,
            ),
          ),
          const SizedBox(height: 17),
          Text(
            descripcion,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 15,
              height: 1.5,
              color: secundario,
            ),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: verde,
              foregroundColor: Colors.white,
              minimumSize: const Size(180, 48),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              boton,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _metrica({
    required String nombre,
    required String valor,
    required String icono,
  }) {
    return Container(
      width: 262,
      height: 164,
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borde),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset('assets/icons/$icono'),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  nombre,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: secundario,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            valor,
            style: GoogleFonts.inter(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: texto,
            ),
          ),
        ],
      ),
    );
  }
}
