import 'tutor_request_detail_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/ati_header.dart';

class TutorRequestsScreen extends StatelessWidget {
  const TutorRequestsScreen({super.key});

  static const Color verde = Color(0xFF245C43);
  static const Color titulo = Color(0xFF004B36);
  static const Color secundario = Color(0xFF52645A);
  static const Color borde = Color(0xFFE6ECE8);
  static const Color texto = Color(0xFF191C1A);

  Widget _icono(String nombre) {
    return SvgPicture.asset('assets/icons/$nombre.svg');
  }

  Widget _indicador({
    required String numero,
    required String nombre,
    required String descripcion,
    required String icono,
    required Color fondoIcono,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 96),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borde),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: fondoIcono,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(child: _icono(icono)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: 16,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      numero,
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: titulo,
                      ),
                    ),
                    Text(
                      nombre,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: texto,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  descripcion,
                  style: GoogleFonts.inter(fontSize: 14, color: secundario),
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
                icono: 'tutor_chat',
                fondoIcono: const Color(0xFFE7F3EC),
              ),
            ),
            SizedBox(
              width: ancho,
              child: _indicador(
                numero: '5',
                nombre: 'En seguimiento',
                descripcion: 'Casos en proceso',
                icono: 'tutor_clock',
                fondoIcono: const Color(0xFFFFF7E5),
              ),
            ),
            SizedBox(
              width: ancho,
              child: _indicador(
                numero: '12',
                nombre: 'Atendidas',
                descripcion: 'Casos concluidos',
                icono: 'tutor_check',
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

  Widget _estudiante(String iniciales, String nombre) {
    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: const Color(0xFFEBECEB),
          child: Text(
            iniciales,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: texto,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Text(
          nombre,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: texto,
          ),
        ),
      ],
    );
  }

  void _verSolicitud(
    BuildContext context,
    String nombre,
    String motivo,
    String estado,
    String fecha,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TutorRequestDetailScreen(
          nombre: nombre,
          motivo: motivo,
          estado: estado,
          fecha: fecha,
        ),
      ),
    );
  }

  DataRow _fila(
    BuildContext context, {
    required String iniciales,
    required String nombre,
    required String motivo,
    required String estado,
    required String fecha,
  }) {
    return DataRow(
      cells: [
        DataCell(_estudiante(iniciales, nombre)),
        DataCell(SizedBox(width: 330, child: Text(motivo))),
        DataCell(_estado(estado)),
        DataCell(Text(fecha)),
        DataCell(
          TextButton(
            onPressed: () =>
                _verSolicitud(context, nombre, motivo, estado, fecha),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Ver',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: titulo,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 12),
                _icono('tutor_arrow'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _tabla(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borde),
        borderRadius: BorderRadius.circular(10),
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
                dataRowMinHeight: 96,
                dataRowMaxHeight: 96,
                horizontalMargin: 24,
                columnSpacing: 30,
                dividerThickness: 0.7,
                headingRowColor: const WidgetStatePropertyAll(
                  Color(0xFFF7F9F7),
                ),
                headingTextStyle: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF3E5146),
                ),
                dataTextStyle: GoogleFonts.inter(fontSize: 14, color: texto),
                columns: const [
                  DataColumn(label: Text('Estudiante')),
                  DataColumn(label: Text('Motivo de canalización')),
                  DataColumn(label: Text('Estado')),
                  DataColumn(label: Text('Fecha')),
                  DataColumn(label: Text('Acciones')),
                ],
                rows: [
                  _fila(
                    context,
                    iniciales: 'ML',
                    nombre: 'María López',
                    motivo: 'Dificultad para comprender los temas',
                    estado: 'Nueva',
                    fecha: '28/10/2026',
                  ),
                  _fila(
                    context,
                    iniciales: 'CR',
                    nombre: 'Carlos Ruiz',
                    motivo: 'Situación académica que requiere acompañamiento',
                    estado: 'En seguimiento',
                    fecha: '27/10/2026',
                  ),
                  _fila(
                    context,
                    iniciales: 'AP',
                    nombre: 'Ana Pérez',
                    motivo: 'Orientación sobre actividad',
                    estado: 'En seguimiento',
                    fecha: '27/10/2026',
                  ),
                ],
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
          const AtiHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 58, 24, 40),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Solicitudes',
                        style: GoogleFonts.inter(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: titulo,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'ATI canaliza a los estudiantes que requieren acompañamiento humano.',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: secundario,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Datos de demostración',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: secundario,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _indicadores(),
                      const SizedBox(height: 110),
                      Text(
                        'Solicitudes recientes',
                        style: GoogleFonts.inter(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: titulo,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _tabla(context),
                      const SizedBox(height: 96),
                      Center(
                        child: ElevatedButton(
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
