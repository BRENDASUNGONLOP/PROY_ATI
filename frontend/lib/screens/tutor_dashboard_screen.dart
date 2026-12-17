import '../services/auth_service.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/ati_header.dart';
import 'tutor_requests_screen.dart';
import 'tutor_request_detail_screen.dart';

class TutorDashboardScreen extends StatelessWidget {
  const TutorDashboardScreen({super.key});

  static const Color verde = Color(0xFF004B36);
  static const Color texto = Color(0xFF191C1A);
  static const Color borde = Color(0xFFE6E8E6);

  static const solicitudes = [
    {
      'iniciales': 'ML',
      'nombre': 'María López',
      'motivo': 'Dificultad para comprender los temas',
      'estado': 'Nueva',
      'fecha': '28/10/2026',
    },
    {
      'iniciales': 'CR',
      'nombre': 'Carlos Ruiz',
      'motivo': 'Situación académica que requiere acompañamiento',
      'estado': 'En seguimiento',
      'fecha': '27/10/2026',
    },
    {
      'iniciales': 'AP',
      'nombre': 'Ana Pérez',
      'motivo': 'Orientación sobre actividad',
      'estado': 'En seguimiento',
      'fecha': '27/10/2026',
    },
  ];

  Widget _indicador({
    required String numero,
    required String nombre,
    required String descripcion,
    required String icono,
    required Color fondoIcono,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 152),
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borde),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: fondoIcono,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(child: SvgPicture.asset('assets/icons/$icono.svg')),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  numero,
                  style: GoogleFonts.inter(
                    fontSize: 38,
                    fontWeight: FontWeight.w700,
                    color: verde,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  nombre,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: texto,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  descripcion,
                  style: GoogleFonts.inter(fontSize: 14, color: texto),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _indicadores() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final ancho = constraints.maxWidth >= 1000
            ? (constraints.maxWidth - 48) / 3
            : constraints.maxWidth;

        return Wrap(
          spacing: 24,
          runSpacing: 16,
          children: [
            SizedBox(
              width: ancho,
              child: _indicador(
                numero: '3',
                nombre: 'Nuevas solicitudes',
                descripcion: 'Requieren tu atención',
                icono: 'tutor_dashboard_chat',
                fondoIcono: const Color(0xFFE7F3EC),
              ),
            ),
            SizedBox(
              width: ancho,
              child: _indicador(
                numero: '5',
                nombre: 'En seguimiento',
                descripcion: 'Casos en proceso',
                icono: 'tutor_dashboard_clock',
                fondoIcono: const Color(0xFFFFF7E5),
              ),
            ),
            SizedBox(
              width: ancho,
              child: _indicador(
                numero: '12',
                nombre: 'Atendidas',
                descripcion: 'Casos concluidos',
                icono: 'tutor_dashboard_check',
                fondoIcono: const Color(0xFFE7F3EC),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _estado(String estado) {
    final nueva = estado == 'Nueva';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: nueva ? const Color(0xFFFFDBDF) : const Color(0xFFFFF4D9),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        estado,
        style: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: nueva ? const Color(0xFF990019) : const Color(0xFF875006),
        ),
      ),
    );
  }

  void _verDetalle(BuildContext context, Map<String, String> solicitud) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TutorRequestDetailScreen(
          nombre: solicitud['nombre']!,
          motivo: solicitud['motivo']!,
          estado: solicitud['estado']!,
          fecha: solicitud['fecha']!,
        ),
      ),
    );
  }

  Widget _tabla(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borde),
        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: DataTable(
                headingRowHeight: 56,
                dataRowMinHeight: 88,
                dataRowMaxHeight: 88,
                horizontalMargin: 24,
                columnSpacing: 24,
                dividerThickness: 0.7,
                headingTextStyle: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: texto,
                ),
                dataTextStyle: GoogleFonts.inter(fontSize: 14, color: texto),
                columns: const [
                  DataColumn(label: Text('Estudiante')),
                  DataColumn(label: Text('Motivo de canalización')),
                  DataColumn(label: Text('Estado')),
                  DataColumn(label: Text('Fecha')),
                  DataColumn(label: Text('')),
                ],
                rows: solicitudes.map((solicitud) {
                  return DataRow(
                    cells: [
                      DataCell(
                        SizedBox(
                          width: 244,
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 20,
                                backgroundColor: const Color(0xFFEBECEB),
                                child: Text(
                                  solicitud['iniciales']!,
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: texto,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(child: Text(solicitud['nombre']!)),
                            ],
                          ),
                        ),
                      ),
                      DataCell(
                        SizedBox(width: 364, child: Text(solicitud['motivo']!)),
                      ),
                      DataCell(
                        SizedBox(
                          width: 184,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: _estado(solicitud['estado']!),
                          ),
                        ),
                      ),
                      DataCell(Text(solicitud['fecha']!)),
                      DataCell(
                        IconButton(
                          tooltip: 'Ver solicitud',
                          onPressed: () => _verDetalle(context, solicitud),
                          icon: SvgPicture.asset(
                            'assets/icons/tutor_dashboard_arrow.svg',
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
              padding: const EdgeInsets.fromLTRB(24, 56, 24, 48),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Panel de atención del tutor',
                        style: GoogleFonts.inter(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: verde,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'ATI canaliza a los estudiantes que requieren acompañamiento humano.',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: const Color(0xFF343B37),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Datos de demostración',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: const Color(0xFF526459),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _indicadores(),
                      const SizedBox(height: 48),
                      Text(
                        'Solicitudes recientes',
                        style: GoogleFonts.inter(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: verde,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _tabla(context),
                      const SizedBox(height: 114),
                      Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const TutorRequestsScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF245C43),
                            foregroundColor: Colors.white,
                            minimumSize: const Size(180, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Ver solicitudes',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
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
