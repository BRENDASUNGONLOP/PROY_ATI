
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class VocabularyScreen extends StatelessWidget {
  const VocabularyScreen({super.key});

  static const verde = Color(0xFF245C43);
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
                  width: double.infinity,
                  constraints: const BoxConstraints(
                    maxWidth: 960,
                    minHeight: 740,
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
                        'Práctica de vocabulario',
                        style: GoogleFonts.inter(
                          fontSize: 26,
                          fontWeight: FontWeight.w500,
                          color: verdeTexto,
                        ),
                      ),

                      const SizedBox(height: 16),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFEFEF),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Text(
                          'Por iniciar',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            color: const Color(0xFF151515),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      _titulo('Objetivo'),

                      const SizedBox(height: 20),

                      _texto(
                        'Ampliar el vocabulario y comprender '
                        'el significado de nuevas palabras.',
                      ),

                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: Divider(
                          height: 1,
                          color: Color(0xFFEEEEEE),
                        ),
                      ),

                      _titulo('Instrucciones'),

                      const SizedBox(height: 20),

                      _texto(
                        'Lee las palabras y relaciona cada '
                        'una con su significado.',
                      ),

                      const SizedBox(height: 14),

                      Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(
                          minHeight: 276,
                        ),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F5F0),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            _palabra(
                              '1. Comprender',
                              'Entender el significado de algo.',
                            ),

                            const SizedBox(height: 16),

                            _palabra(
                              '2. Analizar',
                              'Examinar información detalladamente.',
                            ),

                            const SizedBox(height: 16),

                            _palabra(
                              '3. Sintetizar',
                              'Expresar las ideas principales '
                              'de manera breve.',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: verde,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Volver a mis actividades',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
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

  Widget _titulo(String texto) {
    return Text(
      texto,
      style: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF151515),
      ),
    );
  }

  Widget _texto(String texto) {
    return Text(
      texto,
      style: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w400,
        color: const Color(0xFF151515),
      ),
    );
  }

  Widget _palabra(String palabra, String significado) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _titulo(palabra),
        const SizedBox(height: 12),
        _texto(significado),
      ],
    );
  }
}
