
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../services/chat_service.dart';

class ConsultaAtiScreen extends StatefulWidget {
  const ConsultaAtiScreen({super.key});

  @override
  State<ConsultaAtiScreen> createState() =>
      _ConsultaAtiScreenState();
}

class _ConsultaAtiScreenState
    extends State<ConsultaAtiScreen> {

  static const Color verde = Color(0xFF245C43);
  static const Color guinda = Color(0xFF800020);
  static const Color textoOscuro = Color(0xFF26332C);
  static const Color fondoClaro = Color(0xFFF0F5F0);

  final TextEditingController _controller =
      TextEditingController();

  final ChatService _chatService = ChatService();

  bool _cargando = false;

  String _pregunta = '';
  String _respuesta = '';
  String _categoria = '';
  String _error = '';

  List<dynamic> _fuentes = [];

  // Estudiante ficticio de demostración.
  final String _userId = '2';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _enviarPregunta() async {
    final pregunta = _controller.text.trim();

    if (_cargando) return;

    if (pregunta.isEmpty) {
      setState(() {
        _error = 'Escribe una pregunta para continuar.';
      });
      return;
    }

    setState(() {
      _cargando = true;
      _pregunta = pregunta;
      _respuesta = '';
      _categoria = '';
      _error = '';
      _fuentes = [];
    });

    FocusScope.of(context).unfocus();

    try {
      final resultado = await _chatService.preguntar(
        userId: _userId,
        pregunta: pregunta,
      );

      if (!mounted) return;

      final respuesta = resultado['respuesta'];

      if (respuesta is! String ||
          respuesta.trim().isEmpty) {
        throw const FormatException(
          'Respuesta inválida del servidor',
        );
      }

      setState(() {
        _respuesta = respuesta;

        _categoria =
            resultado['categoria']?.toString() ?? '';

        final fuentes = resultado['fuentes'];

        _fuentes = fuentes is List ? fuentes : [];
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error =
            'No fue posible obtener una respuesta de ATI. '
            'Verifica que el servidor esté funcionando '
            'e intenta nuevamente.';
      });

      debugPrint('Error Consulta ATI: $e');
    } finally {
      if (mounted) {
        setState(() {
          _cargando = false;
        });
      }
    }
  }

  void _nuevaConsulta() {
    _controller.clear();

    setState(() {
      _pregunta = '';
      _respuesta = '';
      _categoria = '';
      _error = '';
      _fuentes = [];
    });
  }

  void _volverAlInicio() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/student-dashboard',
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tieneRespuesta = _respuesta.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: tieneRespuesta ? 65 : 104,
                ),

                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth:
                          tieneRespuesta ? 1289 : 1067,
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [
                        Text(
                          'Consulta al ATI',
                          style: GoogleFonts.inter(
                            fontSize: 30,
                            fontWeight: FontWeight.w700,
                            color: textoOscuro,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          '¿En qué tema necesitas ayuda?',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            color: const Color(0xFF475569),
                          ),
                        ),

                        const SizedBox(height: 20),

                        if (!tieneRespuesta)
                          _buildFormulario(),

                        if (_cargando)
                          _buildCargando(),

                        if (_error.isNotEmpty)
                          _buildError(),

                        if (tieneRespuesta)
                          _buildRespuesta(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // ENCABEZADO INSTITUCIONAL
  // ==========================================

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 80),
      color: verde,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(
        horizontal: 32,
        vertical: 20,
      ),

      child: Text(
        'ATI | Agente Tutor Inteligente',
        style: GoogleFonts.inter(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  // ==========================================
  // FORMULARIO DE CONSULTA
  // ==========================================

  Widget _buildFormulario() {
    return Column(
      children: [
        TextField(
          controller: _controller,
          enabled: !_cargando,
          minLines: 1,
          maxLines: 5,
          maxLength: 2000,

          style: GoogleFonts.inter(
            fontSize: 16,
            color: textoOscuro,
          ),

          decoration: InputDecoration(
            hintText: 'Escribe aquí tu pregunta...',

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 18,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFFD1D5DB),
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: verde,
                width: 2,
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        _botonGuinda(
          texto: 'Enviar pregunta',
          accion: _cargando ? null : _enviarPregunta,
        ),

        const SizedBox(height: 20),

        _botonGuinda(
          texto: 'Volver al inicio',
          accion: _volverAlInicio,
        ),

        const SizedBox(height: 12),

        Text(
          'Modo demostración',
          style: GoogleFonts.inter(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  // ==========================================
  // INDICADOR DE CARGA
  // ==========================================

  Widget _buildCargando() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),

      child: Center(
        child: Column(
          children: [
            const CircularProgressIndicator(
              color: verde,
            ),

            const SizedBox(height: 16),

            Text(
              'ATI está analizando tu pregunta...',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: verde,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'La respuesta puede tardar unos minutos.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // RESPUESTA DE LA INTELIGENCIA ARTIFICIAL
  // ==========================================

  Widget _buildRespuesta() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),

          decoration: BoxDecoration(
            border: Border.all(
              color: const Color(0xFFD1D5DB),
            ),
            borderRadius: BorderRadius.circular(12),
          ),

          child: SelectableText(
            _pregunta,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: textoOscuro,
            ),
          ),
        ),

        const SizedBox(height: 20),

        Text(
          'Respuesta',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: textoOscuro,
          ),
        ),

        const SizedBox(height: 8),

        SelectableText(
          _respuesta,
          style: GoogleFonts.inter(
            fontSize: 15,
            height: 1.6,
            color: textoOscuro,
          ),
        ),

        const SizedBox(height: 20),

        if (_categoria.isNotEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: fondoClaro,
              borderRadius: BorderRadius.circular(8),
            ),

            child: Text(
              'Tipo de consulta: $_categoria',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: verde,
              ),
            ),
          ),

        if (_fuentes.isNotEmpty) ...[
          const SizedBox(height: 24),
          _buildFuentes(),
        ],

        const SizedBox(height: 24),

        Wrap(
          spacing: 16,
          runSpacing: 12,

          children: [
            _botonGuinda(
              texto: 'Consultar ATI',
              accion: _nuevaConsulta,
              ancho: 200,
            ),

            OutlinedButton(
              onPressed: _volverAlInicio,

              style: OutlinedButton.styleFrom(
                foregroundColor: textoOscuro,
                minimumSize: const Size(120, 48),

                side: const BorderSide(
                  color: textoOscuro,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),

              child: Text(
                'Finalizar',
                style: GoogleFonts.inter(fontSize: 16),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ==========================================
  // FUENTES DOCUMENTALES DEL RAG
  // ==========================================

  Widget _buildFuentes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          'Fuentes consultadas',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: textoOscuro,
          ),
        ),

        const SizedBox(height: 8),

        ..._fuentes.map((fuente) {
          String documento;
          String pagina = '';

          if (fuente is Map) {
            documento = (
              fuente['documento'] ??
              fuente['nombre'] ??
              fuente['fuente'] ??
              'Documento institucional'
            ).toString();

            if (fuente['pagina'] != null) {
              pagina = 'Página ${fuente['pagina']}';
            }
          } else {
            documento = fuente.toString();
          }

          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: fondoClaro,
              borderRadius: BorderRadius.circular(8),
            ),

            child: Row(
              children: [
                const Icon(
                  Icons.description_outlined,
                  color: verde,
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [
                      SelectableText(
                        documento,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: textoOscuro,
                        ),
                      ),

                      if (pagina.isNotEmpty)
                        Text(
                          pagina,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: verde,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  // ==========================================
  // MANEJO DE ERRORES
  // ==========================================

  Widget _buildError() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFFFCE8E8),
        borderRadius: BorderRadius.circular(8),
      ),

      child: Text(
        _error,
        style: GoogleFonts.inter(
          color: guinda,
          fontSize: 14,
        ),
      ),
    );
  }

  // ==========================================
  // BOTONES INSTITUCIONALES
  // ==========================================

  Widget _botonGuinda({
    required String texto,
    required VoidCallback? accion,
    double ancho = 180,
  }) {
    return ElevatedButton(
      onPressed: accion,

      style: ElevatedButton.styleFrom(
        backgroundColor: guinda,
        foregroundColor: Colors.white,
        minimumSize: Size(ancho, 48),
        elevation: 0,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),

      child: Text(
        texto,
        style: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
