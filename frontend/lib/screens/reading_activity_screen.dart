
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReadingActivityScreen extends StatefulWidget {
  const ReadingActivityScreen({super.key});

  @override
  State<ReadingActivityScreen> createState() =>
      _ReadingActivityScreenState();
}

class _ReadingActivityScreenState
    extends State<ReadingActivityScreen> {
  static const verde = Color(0xFF245C43);
  static const verdeTexto = Color(0xFF245F47);

  final TextEditingController _respuestaController =
      TextEditingController();

  bool _completada = false;

  @override
  void dispose() {
    _respuestaController.dispose();
    super.dispose();
  }

  void _finalizarActividad() {
    if (_respuestaController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Escribe tu respuesta antes de finalizar.'),
        ),
      );
      return;
    }

    setState(() {
      _completada = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Actividad finalizada en modo demostración.'),
        backgroundColor: verde,
      ),
    );
  }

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
              padding: const EdgeInsets.fromLTRB(16, 32, 16, 24),
              child: Center(
                child: Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(
                    maxWidth: 960,
                    minHeight: 820,
                  ),
                  padding: const EdgeInsets.all(23),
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
                        'Comprensión lectora',
                        style: GoogleFonts.inter(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: verdeTexto,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: _completada
                              ? const Color(0xFFD4F3DF)
                              : const Color(0xFFFFE4D6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _completada ? 'Completada' : 'Pendiente',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: _completada
                                ? const Color(0xFF006B2A)
                                : const Color(0xFFA63700),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      _tituloSeccion('Objetivo de aprendizaje'),

                      const SizedBox(height: 6),

                      _texto(
                        'Identificar la idea principal y las ideas '
                        'secundarias de un texto.',
                      ),

                      _separador(),

                      _tituloSeccion('Instrucciones'),

                      const SizedBox(height: 8),

                      _texto('1. Lee cuidadosamente el texto.'),

                      const SizedBox(height: 6),

                      _texto('2. Identifica la idea principal.'),

                      const SizedBox(height: 6),

                      _texto(
                        '3. Escribe un resumen con tus propias palabras.',
                      ),

                      _separador(),

                      _tituloSeccion('Texto de práctica'),

                      const SizedBox(height: 10),

                      Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(
                          minHeight: 110,
                        ),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEEF5EE),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'La lectura es una herramienta fundamental '
                          'para adquirir conocimientos. A través de ella '
                          'podemos desarrollar el pensamiento crítico, '
                          'ampliar nuestro vocabulario y comprender '
                          'mejor nuestro entorno.',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: const Color(0xFF26332C),
                          ),
                        ),
                      ),

                      _separador(),

                      _tituloSeccion('Tu respuesta'),

                      const SizedBox(height: 10),

                      TextField(
                        controller: _respuestaController,
                        readOnly: _completada,
                        minLines: 4,
                        maxLines: 8,
                        style: GoogleFonts.inter(fontSize: 14),
                        decoration: InputDecoration(
                          hintText: 'Escribe aquí la idea principal...',
                          hintStyle: GoogleFonts.inter(
                            color: const Color(0xFFAAAAAA),
                            fontSize: 14,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.all(16),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: Color(0xFFD0D0D0),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: verde,
                              width: 2,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: verde,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: _completada
                              ? null
                              : _finalizarActividad,
                          child: Text(
                            _completada
                                ? 'Actividad completada'
                                : 'Finalizar actividad',
                            style: GoogleFonts.inter(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Center(
                        child: TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Volver a mis actividades',
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              color: verde,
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

  Widget _texto(String texto) {
    return Text(
      texto,
      style: GoogleFonts.inter(
        fontSize: 15,
        color: const Color(0xFF444444),
      ),
    );
  }

  Widget _separador() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 14),
      child: Divider(
        height: 1,
        color: Color(0xFFE0E0E0),
      ),
    );
  }
}
