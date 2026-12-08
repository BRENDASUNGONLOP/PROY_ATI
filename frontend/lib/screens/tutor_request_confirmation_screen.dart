
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TutorRequestConfirmationScreen extends StatelessWidget {
  const TutorRequestConfirmationScreen({super.key});

  static const verde = Color(0xFF245C43);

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
              padding: EdgeInsets.fromLTRB(
                24,
                ancho >= 900 ? 144 : 80,
                24,
                40,
              ),
              child: Center(
                child: Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(
                    maxWidth: 1282,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.center,
                    children: [
                      Text(
                        '¡Solicitud enviada!',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: ancho >= 900 ? 64 : 36,
                          fontWeight: FontWeight.w800,
                          color: verde,
                        ),
                      ),

                      const SizedBox(height: 64),

                      Text(
                        'Tu solicitud ha sido validada correctamente.\n'
                        'El envío al tutor está pendiente de integración.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: ancho >= 900 ? 24 : 18,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF475569),
                        ),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        'Modo demostración',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: const Color(0xFF666666),
                        ),
                      ),

                      SizedBox(
                        height: ancho >= 900 ? 120 : 60,
                      ),

                      SizedBox(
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
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              '/student-dashboard',
                              (route) => false,
                            );
                          },
                          child: Text(
                            'Volver al panel',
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
