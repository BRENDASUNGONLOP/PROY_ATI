import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/ati_header.dart';

class TutorAttendedScreen extends StatelessWidget {
  const TutorAttendedScreen({super.key});

  static const Color verde = Color(0xFF004B36);
  static const Color fondo = Color(0xFFFAFCFB);
  static const Color borde = Color(0xFFE4EAE7);
  static const Color texto = Color(0xFF193027);

  static const solicitudes = [
    {
      'iniciales': 'LG',
      'nombre': 'Luis García',
      'motivo': 'Consulta de horarios',
      'fecha': '25/10/2026',
    },
    {
      'iniciales': 'DM',
      'nombre': 'Daniela Morales',
      'motivo': 'Apoyo en tareas',
      'fecha': '24/10/2026',
    },
    {
      'iniciales': 'JT',
      'nombre': 'José Torres',
      'motivo': 'Orientación académica',
      'fecha': '20/10/2026',
    },
    {
      'iniciales': 'SR',
      'nombre': 'Sofía Ramírez',
      'motivo': 'Dudas en examen',
      'fecha': '18/10/2026',
    },
    {
      'iniciales': 'MC',
      'nombre': 'Miguel Cruz',
      'motivo': 'Recomendación de cursos',
      'fecha': '15/10/2026',
    },
  ];

  void _verDetalle(BuildContext context, Map<String, String> solicitud) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          solicitud['nombre']!,
          style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: verde),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Solicitud de demostración'),
            const SizedBox(height: 20),
            Text('Motivo: ${solicitud['motivo']}'),
            const SizedBox(height: 12),
            Text('Fecha: ${solicitud['fecha']}'),
            const SizedBox(height: 12),
            const Text('Estado: Atendida'),
            const SizedBox(height: 16),
            const Text('La respuesta histórica aún no está disponible.'),
          ],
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

  Widget _estudiante(Map<String, String> solicitud) {
    return SizedBox(
      width: 312,
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: const Color(0xFFEEF2F0),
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
          Expanded(
            child: Text(
              solicitud['nombre']!,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: texto,
              ),
            ),
          ),
        ],
      ),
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
                headingRowHeight: 64,
                dataRowMinHeight: 88,
                dataRowMaxHeight: 88,
                horizontalMargin: 24,
                columnSpacing: 24,
                dividerThickness: 0.8,
                headingRowColor: const WidgetStatePropertyAll(
                  Color(0xFFF5F8F6),
                ),
                headingTextStyle: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: texto,
                ),
                dataTextStyle: GoogleFonts.inter(fontSize: 16, color: texto),
                columns: const [
                  DataColumn(label: Text('Estudiante')),
                  DataColumn(label: Text('Motivo')),
                  DataColumn(label: Text('Fecha')),
                  DataColumn(label: Text('Ver detalle')),
                ],
                rows: solicitudes.map((solicitud) {
                  return DataRow(
                    cells: [
                      DataCell(_estudiante(solicitud)),
                      DataCell(
                        SizedBox(width: 392, child: Text(solicitud['motivo']!)),
                      ),
                      DataCell(
                        SizedBox(
                          width: 148,
                          child: Text(
                            solicitud['fecha']!,
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              color: texto,
                            ),
                          ),
                        ),
                      ),
                      DataCell(
                        SizedBox(
                          width: 100,
                          child: Center(
                            child: IconButton(
                              tooltip: 'Ver detalle',
                              onPressed: () => _verDetalle(context, solicitud),
                              icon: SvgPicture.asset(
                                'assets/icons/tutor_view_detail.svg',
                              ),
                            ),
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
      backgroundColor: fondo,
      body: Column(
        children: [
          const AtiHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 62, 24, 40),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1096),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Solicitudes atendidas',
                        style: GoogleFonts.inter(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: verde,
                        ),
                      ),
                      const SizedBox(height: 30),
                      OutlinedButton(
                        onPressed: () {
                          Navigator.maybePop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: verde,
                          minimumSize: const Size(180, 48),
                          side: const BorderSide(color: Color(0xFFCDDED5)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          '←  Volver',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 48),
                      Text(
                        'Datos de demostración',
                        style: GoogleFonts.inter(fontSize: 12, color: texto),
                      ),
                      const SizedBox(height: 8),
                      _tabla(context),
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
