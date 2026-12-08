
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AcademicProgressScreen extends StatelessWidget {
  const AcademicProgressScreen({super.key});

  static const verde = Color(0xFF245C43);
  static const guinda = Color(0xFF800020);
  static const fondoVerde = Color(0xFFF0F5F0);
  static const textoOscuro = Color(0xFF26332C);
  static const textoSecundario = Color(0xFF475569);

  @override
  Widget build(BuildContext context) {
    final ancho = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 80),
            padding: const EdgeInsets.symmetric(
              horizontal: 32,
              vertical: 20,
            ),
            alignment: Alignment.centerLeft,
            color: verde,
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
              padding: EdgeInsets.symmetric(
                horizontal: ancho >= 1000 ? 80 : 20,
                vertical: 48,
              ),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(
                    maxWidth: 1280,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mi progreso académico',
                        style: GoogleFonts.inter(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: textoOscuro,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Consulta tus avances y las actividades '
                        'completadas.',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: textoSecundario,
                        ),
                      ),

                      const SizedBox(height: 32),

                      _buildProgressCard(),

                      const SizedBox(height: 32),

                      Text(
                        'Mis avances',
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: textoOscuro,
                        ),
                      ),

                      const SizedBox(height: 16),

                      _buildAvance(
                        'Comprensión lectora',
                        0.80,
                      ),

                      const SizedBox(height: 16),

                      _buildAvance(
                        'Vocabulario',
                        0.60,
                      ),

                      const SizedBox(height: 32),

                      Container(
                        constraints: const BoxConstraints(
                          maxWidth: 276,
                        ),
                        child: Text(
                          '⚠ Tienes una actividad pendiente. '
                          'Organiza tu tiempo para completarla.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: textoOscuro,
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      Center(
                        child: SizedBox(
                          width: 180,
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: verde,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Volver al inicio',
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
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

  Widget _buildProgressCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: fondoVerde,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Progreso general',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: textoOscuro,
                  ),
                ),
              ),
              Text(
                '75%',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: verde,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          _barraProgreso(0.75, 12),

          const SizedBox(height: 16),

          Text(
            '75 de cada 100 puntos de progreso',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: textoSecundario,
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            height: 1,
            child: SvgPicture.asset(
              'assets/icons/progress_divider.svg',
              fit: BoxFit.fill,
            ),
          ),

          const SizedBox(height: 16),

          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Row(
              children: [
                Expanded(
                  child: _buildIndicador(
                    titulo: 'Actividades completadas',
                    cantidad: '6',
                    fondo: Colors.white,
                    color: verde,
                  ),
                ),

                Expanded(
                  child: _buildIndicador(
                    titulo: 'Pendientes',
                    cantidad: '2',
                    fondo: const Color(0xFFFDF2F4),
                    color: guinda,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndicador({
    required String titulo,
    required String cantidad,
    required Color fondo,
    required Color color,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 100),
      padding: const EdgeInsets.all(16),
      color: fondo,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: textoSecundario,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            cantidad,
            style: GoogleFonts.inter(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvance(String titulo, double progreso) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                titulo,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: textoOscuro,
                ),
              ),
            ),

            Text(
              '${(progreso * 100).round()}%',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: verde,
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        _barraProgreso(progreso, 10),
      ],
    );
  }

  Widget _barraProgreso(double valor, double altura) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(altura / 2),
      child: LinearProgressIndicator(
        value: valor,
        minHeight: altura,
        backgroundColor: const Color(0xFFD9D9D9),
        valueColor: const AlwaysStoppedAnimation<Color>(
          verde,
        ),
      ),
    );
  }
}
