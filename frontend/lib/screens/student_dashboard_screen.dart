
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class StudentDashboardScreen extends StatelessWidget {
  const StudentDashboardScreen({super.key});

  static const Color verde = Color(0xFF245C43);
  static const Color guinda = Color(0xFF800020);
  static const Color fondoClaro = Color(0xFFF0F5F0);
  static const Color textoOscuro = Color(0xFF26332C);

  void _pendiente(BuildContext context, String modulo) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$modulo: módulo pendiente de integración'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 40,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '¡Hola! Bienvenido a tu espacio de aprendizaje',
                      style: GoogleFonts.inter(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: textoOscuro,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Consulta tu avance y descubre cuál es el siguiente paso.',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF475569),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Modo demostración',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 72),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        if (constraints.maxWidth >= 1000) {
                          return Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              const SizedBox(width: 39),
                              Expanded(
                                flex: 5,
                                child:_buildAcademicSection(context),

                              ),
                              const SizedBox(width: 80),
                              Expanded(
                                flex: 5,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 102,
                                  ),
                                  child: Center(
                                    child: _buildAtiCard(context),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 40),
                            ],
                          );
                        }

                        return Column(
                          children: [
                           _buildAcademicSection(context),

                            const SizedBox(height: 32),
                            _buildAtiCard(context),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Barra superior de navegación.
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      color: verde,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 16,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final brand = Text(
            'ATI | Agente Tutor Inteligente',
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          );

          final navigation = [
            _navButton(
              'Mi horario',
              () => Navigator.pushNamed(context, '/mi-horario')
            ),
            _navButton(
              'Mis actividades',
              () => Navigator.pushNamed(context, '/mis-actividades'),
            ),
            _navButton(
              'Buscar tutor',
              () => Navigator.pushNamed(context, '/buscar-tutor')
            ),
            _navButton(
              'Consultar ATI',
              () => Navigator.pushNamed(context, '/consulta-ati')
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/login',
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: guinda,
                foregroundColor: Colors.white,
                minimumSize: const Size(180, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Cerrar sesión',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ];

          if (constraints.maxWidth < 1100) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                brand,
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: navigation,
                ),
              ],
            );
          }

          return Row(
            children: [
              brand,
              const Spacer(),
              ...navigation,
            ],
          );
        },
      ),
    );
  }

  Widget _navButton(String label, VoidCallback onPressed) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  // Sección de progreso y recomendaciones.
  Widget _buildAcademicSection(BuildContext context) {
  return Column(
    children: [
      MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.pushNamed(
              context,
              '/progreso-academico',
            );
          },
          child: _buildProgressCard(),
        ),
      ),
      const SizedBox(height: 40),
      _buildRecommendationCard(),
    ],
  );
}

  Widget _buildProgressCard() {
    return Container(
      constraints: const BoxConstraints(maxWidth: 522),
      width: double.infinity,
      height: 400,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: fondoClaro,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            'Mi progreso académico',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: verde,
            ),
          ),
          const Spacer(),

          // Recursos SVG originales de Figma.
          SizedBox(
            width: 216,
            height: 216,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(
                  'assets/icons/progress_background.svg',
                  width: 200,
                  height: 200,
                ),
                Transform.rotate(
                  angle: -1.57079632679,
                  child: SvgPicture.asset(
                    'assets/icons/progress_indicator.svg',
                    width: 216,
                    height: 216,
                  ),
                ),
                Text(
                  '75% Completado',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          // Barra de progreso de demostración.
          SizedBox(
            width: 284,
            height: 28,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: const LinearProgressIndicator(
                value: 0.75,
                backgroundColor: Color(0xFFD9D9D9),
                valueColor: AlwaysStoppedAnimation<Color>(
                  verde,
                ),
              ),
            ),
          ),

          const SizedBox(height: 28),
        ],
      ),
    );
  }

  Widget _buildRecommendationCard() {
    return Container(
      constraints: const BoxConstraints(maxWidth: 450),
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: fondoClaro,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            'Recomendación de ATI',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: verde,
            ),
          ),
          const SizedBox(height: 28),
          Text(
            '⚠ Tienes una actividad pendiente. '
            'Organiza tu tiempo para completarla.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  // Acceso al asistente de inteligencia artificial.
  Widget _buildAtiCard(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 487),
      width: double.infinity,
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: Colors.black),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {
  Navigator.pushNamed(context, '/consulta-ati');
},
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 26,
            ),
            child: Column(
              children: [
                Text(
                  'Consultar ATI',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Solicita orientación para continuar aprendiendo',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
