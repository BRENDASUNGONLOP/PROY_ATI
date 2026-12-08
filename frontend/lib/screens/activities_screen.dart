
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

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
                  constraints: const BoxConstraints(maxWidth: 960),
                  padding: const EdgeInsets.fromLTRB(15, 19, 15, 17),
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
                        'Mis actividades',
                        style: GoogleFonts.inter(
                          fontSize: 26,
                          fontWeight: FontWeight.w500,
                          color: verdeTexto,
                        ),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        'Revisa tus actividades y su estado.',
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          color: const Color(0xFF666666),
                        ),
                      ),

                      const SizedBox(height: 20),

                      _buildActivityCard(
                        context,
                        titulo: 'Comprensión lectora',
                        descripcion:
                            'Identifica la idea principal de un texto.',
                        estado: 'Pendiente',
                        fondoEstado: const Color(0xFFFFE4D6),
                        colorEstado: const Color(0xFFA63700),
                        textoBoton: 'Ver actividad',
                        botonSolido: true,
                      ),

                      const SizedBox(height: 16),

                      _buildActivityCard(
                        context,
                        titulo: 'Resumen de lectura',
                        descripcion:
                            'Resume un texto con tus propias palabras.',
                        estado: 'Completada',
                        fondoEstado: const Color(0xFFD4F3DF),
                        colorEstado: const Color(0xFF006B2A),
                        textoBoton: 'Consultar detalle',
                        botonSolido: false,
                      ),

                      const SizedBox(height: 16),

                      _buildActivityCard(
                        context,
                        titulo: 'Práctica de vocabulario',
                        descripcion:
                            'Repasa las palabras clave del tema.',
                        estado: 'Por iniciar',
                        fondoEstado: const Color(0xFFEFEFEF),
                        colorEstado: const Color(0xFF252525),
                        textoBoton: 'Ver actividad',
                        botonSolido: false,
                      ),

                      const SizedBox(height: 18),

                      SizedBox(
                        width: double.infinity,
                        height: 65,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: verde,
                            foregroundColor: Colors.white,
                            elevation: 0,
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

  Widget _buildActivityCard(
    BuildContext context, {
    required String titulo,
    required String descripcion,
    required String estado,
    required Color fondoEstado,
    required Color colorEstado,
    required String textoBoton,
    required bool botonSolido,
  }) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 160),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE0E0E0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  titulo,
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF151515),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: fondoEstado,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  estado,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: colorEstado,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            descripcion,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: const Color(0xFF666666),
            ),
          ),

          const SizedBox(height: 18),

          SizedBox(
            width: double.infinity,
            height: 56,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                backgroundColor:
                    botonSolido ? verde : Colors.white,
                foregroundColor:
                    botonSolido ? Colors.white : verde,
                side: const BorderSide(color: verde),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
  if (titulo == 'Comprensión lectora') {
    Navigator.pushNamed(
      context,
      '/comprension-lectora',
    );
  } else if (titulo == 'Resumen de lectura') {
    Navigator.pushNamed(
      context,
      '/resumen-lectura',
    );
  } else if (titulo == 'Práctica de vocabulario') {
    Navigator.pushNamed(
      context,
      '/practica-vocabulario',
    );
  }
},
              child: Text(
                textoBoton,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
