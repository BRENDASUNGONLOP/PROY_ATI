
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  static const verde = Color(0xFF245C43);
  static const guinda = Color(0xFF800020);
  static const verdeTexto = Color(0xFF245F47);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 80),
            color: verde,
            padding: const EdgeInsets.symmetric(
              horizontal: 32,
              vertical: 20,
            ),
            alignment: Alignment.centerLeft,
            child: Text(
              'ATI | Agente Tutor Inteligente',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 48, 16, 24),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 960),
                  padding: const EdgeInsets.fromLTRB(15, 19, 15, 13),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFCFCFC),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFE0E0E0),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mi horario',
                        style: GoogleFonts.inter(
                          fontSize: 26,
                          fontWeight: FontWeight.w500,
                          color: verdeTexto,
                        ),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        'Consulta tus clases y actividades programadas.',
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          color: const Color(0xFF666666),
                        ),
                      ),

                      const SizedBox(height: 16),

                      _buildDayCard(
                        dia: 'Lunes',
                        hora: '08:00',
                        actividad: 'Comprensión lectora',
                        lugar: 'Aula 2',
                        color: verde,
                        fondo: const Color(0xFFF0F5F0),
                      ),

                      const SizedBox(height: 15),

                      _buildDayCard(
                        dia: 'Martes',
                        hora: '10:00',
                        actividad: 'Actividades de aprendizaje',
                        lugar: 'Aula virtual',
                        color: guinda,
                        fondo: const Color(0xFFF7EDF0),
                      ),

                      const SizedBox(height: 15),

                      SizedBox(
                        width: double.infinity,
                        height: 65,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: verdeTexto,
                            side: const BorderSide(
                              color: verdeTexto,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              '/student-dashboard',
                              (route) => false,
                            );
                          },
                          child: Text(
                            'Volver al inicio',
                            style: GoogleFonts.inter(
                              fontSize: 20,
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

  Widget _buildDayCard({
    required String dia,
    required String hora,
    required String actividad,
    required String lugar,
    required Color color,
    required Color fondo,
  }) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 130),
      padding: const EdgeInsets.fromLTRB(15, 20, 15, 15),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            dia,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF151515),
            ),
          ),

          const SizedBox(height: 14),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 69,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  hora,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      actividad,
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF151515),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      lugar,
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        color: const Color(0xFF666666),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
