
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReadingSummaryScreen extends StatelessWidget {
  const ReadingSummaryScreen({super.key});

  static const verde = Color(0xFF245C43);
  static const verdeTexto = Color(0xFF245F47);
  static const fondoVerde = Color(0xFFF0F5F0);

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
                  width: double.infinity,
                  constraints: const BoxConstraints(
                    maxWidth: 960,
                    minHeight: 760,
                  ),
                  padding: const EdgeInsets.fromLTRB(15, 19, 15, 24),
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
                        'Resumen de lectura',
                        style: GoogleFonts.inter(
                          fontSize: 26,
                          fontWeight: FontWeight.w500,
                          color: verdeTexto,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD4F3DF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Completada',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF006B2A),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      _tituloSeccion('Descripción'),

                      const SizedBox(height: 6),

                      Text(
                        'Actividad para desarrollar la capacidad '
                        'de sintetizar información y expresar las '
                        'ideas principales de un texto.',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: const Color(0xFF666666),
                        ),
                      ),

                      _separador(),

                      _tituloSeccion('Resultado de la actividad'),

                      const SizedBox(height: 8),

                      Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(
                          minHeight: 100,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: fondoVerde,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              '100%',
                              style: GoogleFonts.inter(
                                fontSize: 36,
                                fontWeight: FontWeight.w700,
                                color: verde,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              'Actividad completada',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: verde,
                              ),
                            ),
                          ],
                        ),
                      ),

                      _separador(),

                      _tituloSeccion('Aprendizajes obtenidos'),

                      const SizedBox(height: 10),

                      _aprendizaje(
                        'Identificación de ideas principales.',
                      ),

                      _aprendizaje(
                        'Organización de información.',
                      ),

                      _aprendizaje(
                        'Elaboración de resúmenes.',
                      ),

                      const SizedBox(height: 24),

                      _tituloSeccion('Retroalimentación'),

                      const SizedBox(height: 10),

                      Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(
                          minHeight: 72,
                        ),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: fondoVerde,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '¡Excelente trabajo! Has completado '
                          'satisfactoriamente esta actividad.',
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            color: const Color(0xFF26332C),
                          ),
                        ),
                      ),

                      const SizedBox(height: 60),

                      Center(
                        child: SizedBox(
                          width: 199,
                          height: 69,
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
                              'Volver a mis actividades',
                              textAlign: TextAlign.center,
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

  Widget _tituloSeccion(String texto) {
    return Text(
      texto,
      style: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF151515),
      ),
    );
  }

  Widget _aprendizaje(String texto) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 12,
        bottom: 6,
      ),
      child: Text(
        '• $texto',
        style: GoogleFonts.inter(
          fontSize: 15,
          color: const Color(0xFF333333),
        ),
      ),
    );
  }

  Widget _separador() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 24),
      child: Divider(
        height: 1,
        color: Color(0xFFE0E0E0),
      ),
    );
  }
}
